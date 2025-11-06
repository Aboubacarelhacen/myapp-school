# PayTR Payment Gateway Integration

This document explains the complete PayTR payment gateway integration implemented in the QR Menu API project.

## 🏗️ Architecture Overview

The PayTR integration follows the Clean Architecture pattern with clear separation of concerns:

- **Domain Layer**: Payment entity and IPayTRService interface
- **Application Layer**: Payment service, DTOs, and business logic
- **Infrastructure Layer**: PayTRService implementation and HTTP client
- **API Layer**: PaymentsController with REST endpoints

## 📁 File Structure

```
api/
├── QR_Menu.Domain/
│   ├── Payment.cs                           # Payment entity
│   └── Common/Interfaces/
│       └── IPayTRService.cs                 # PayTR service interface
├── QR_Menu.Application/
│   └── Payments/
│       ├── DTOs/
│       │   ├── PaymentCreateDto.cs          # Payment creation DTO
│       │   ├── PaymentReadDto.cs            # Payment read DTO
│       │   ├── PayTRDirectPaymentRequest.cs # Direct payment request
│       │   ├── PayTRDirectPaymentResponse.cs # Direct payment response
│       │   ├── PayTRCreateLinkRequest.cs    # Payment link creation request
│       │   ├── PayTRCreateLinkResponse.cs   # Payment link creation response
│       │   └── PayTRCallbackRequest.cs      # Webhook callback DTO
│       ├── PaymentService.cs                # Payment business logic
│       └── PaymentProfile.cs                # AutoMapper profile
├── QR_Menu.Infrastructure/
│   ├── Services/
│   │   └── PayTRService.cs                  # PayTR API implementation
│   └── AppDbContext.cs                      # Database context (updated)
└── QR_Menu.Api/
    └── Controllers/
        └── PaymentsController.cs             # Payment REST endpoints
```

## 🔧 Configuration

### 1. AppSettings Configuration

Add the following configuration to `appsettings.json`:

```json
{
  "PayTR": {
    "MerchantId": "your-merchant-id",
    "MerchantKey": "your-merchant-key",
    "MerchantSalt": "your-merchant-salt",
    "TestMode": true
  }
}
```

### 2. Dependency Injection

The services are automatically registered in `Program.cs`:

```csharp
// PayTR Services
builder.Services.AddHttpClient<IPayTRService, PayTRService>();
builder.Services.AddScoped<PaymentService>();
```

## 🚀 API Endpoints

### 1. Direct Payment Processing

**POST** `/api/Payments/direct-payment`

Process credit card payments directly through PayTR.

**Request Body:**

```json
{
  "userId": "guid",
  "restaurantId": "guid (optional)",
  "orderId": "guid (optional)",
  "amount": 100.5,
  "currency": "TRY",
  "installmentCount": "0",
  "customerEmail": "customer@example.com",
  "customerName": "John Doe",
  "customerPhone": "+905551234567",
  "customerAddress": "Customer Address",
  "basketItems": "[{\"name\":\"Product 1\",\"price\":50.25,\"quantity\":2}]",
  "cardHolderName": "JOHN DOE",
  "cardNumber": "4111111111111111",
  "cardExpireMonth": "12",
  "cardExpireYear": "2025",
  "cardCvc": "123",
  "successUrl": "https://yourapp.com/success",
  "failUrl": "https://yourapp.com/fail"
}
```

**Response:**

```json
{
  "message_TR": "Ödeme başarıyla işlendi",
  "message_EN": "Payment processed successfully",
  "statusCode": "200",
  "data": {
    "success": true,
    "status": "success",
    "token": "payment-token",
    "postUrl": "https://www.paytr.com/odeme/guvenli/...",
    "transactionId": "transaction-id"
  }
}
```

### 2. Create Payment Link

**POST** `/api/Payments/create-link`

Generate a shareable payment link with QR code.

**Request Body:**

```json
{
  "userId": "guid",
  "restaurantId": "guid (optional)",
  "orderId": "guid (optional)",
  "amount": 100.5,
  "currency": "TRY",
  "installmentCount": "0",
  "customerEmail": "customer@example.com",
  "customerName": "John Doe",
  "customerPhone": "+905551234567",
  "customerAddress": "Customer Address",
  "basketItems": "[{\"name\":\"Product 1\",\"price\":50.25,\"quantity\":2}]",
  "linkExpireDate": "2024-12-31 23:59:59",
  "linkDescription": "Payment for Order #123",
  "linkImageUrl": "https://yourapp.com/logo.png",
  "successUrl": "https://yourapp.com/success",
  "failUrl": "https://yourapp.com/fail"
}
```

**Response:**

```json
{
  "message_TR": "Ödeme linki başarıyla oluşturuldu",
  "message_EN": "Payment link created successfully",
  "statusCode": "200",
  "data": {
    "success": true,
    "status": "success",
    "linkId": "link-id",
    "linkUrl": "https://www.paytr.com/odeme/link/...",
    "qrCodeUrl": "https://www.paytr.com/odeme/qr/..."
  }
}
```

### 3. Delete Payment Link

**DELETE** `/api/Payments/delete-link/{linkId}`

Delete an existing payment link.

**Response:**

```json
{
  "message_TR": "Ödeme linki başarıyla silindi",
  "message_EN": "Payment link deleted successfully",
  "statusCode": "200"
}
```

### 4. Webhook Callback

**POST** `/api/Payments/callback`

Process PayTR webhook callbacks (no authentication required).

**Form Data:**

```
merchant_key=your-key
hash=calculated-hash
token=payment-token
status=success
reason=Payment successful
reason_code=100
merchant_order_id=QR-20241201-143022-1234
payment_amount=10050
currency=TL
installment_count=0
payment_type=card
card_mask=4111********1111
card_holder_name=JOHN DOE
card_issuer=Garanti
card_brand=Visa
transaction_id=transaction-id
test_mode=1
basket_items=[{"name":"Product 1","price":50.25,"quantity":2}]
customer_name=John Doe
customer_email=customer@example.com
customer_phone=+905551234567
customer_address=Customer Address
ip_address=192.168.1.1
payment_date=2024-12-01 14:30:22
```

**Response:**

```json
{
  "message_TR": "Callback başarıyla işlendi",
  "message_EN": "Callback processed successfully",
  "statusCode": "200"
}
```

### 5. Get Payments

**GET** `/api/Payments/GetPayments`

Retrieve all payments with filtering and pagination.

**Query Parameters:**

- `userId` (optional): Filter by user ID
- `restaurantId` (optional): Filter by restaurant ID
- `status` (optional): Filter by payment status
- `startDate` (optional): Filter by start date
- `endDate` (optional): Filter by end date
- `pageNumber` (optional): Page number for pagination
- `pageSize` (optional): Page size for pagination

### 6. Get My Payments

**GET** `/api/Payments/GetMyPayments`

Retrieve current user's payments (requires authentication).

### 7. Get Payment by ID

**GET** `/api/Payments/GetPaymentById/{paymentId}`

Retrieve a specific payment by ID.

### 8. Get Payment by Order Number

**GET** `/api/Payments/GetPaymentByOrderNumber/{orderNumber}`

Retrieve a payment by order number.

## 🔐 Security Features

### 1. HMAC-SHA256 Token Generation

The integration implements secure token generation using HMAC-SHA256:

```csharp
public string GenerateToken(string concatenatedFields)
{
    using var hmac = new HMACSHA256(Encoding.UTF8.GetBytes(_merchantKey));
    var hash = hmac.ComputeHash(Encoding.UTF8.GetBytes(concatenatedFields));
    return Convert.ToBase64String(hash);
}
```

### 2. Field Concatenation

Different field concatenation methods for different API endpoints:

- **Direct Payment**: `merchantId + userIp + merchantOrderId + email + paymentAmount + paymentType + installmentCount + currency + testMode + noInstallment + maxInstallment + basketItems + merchantSalt`
- **Create Link**: `merchantId + userIp + merchantOrderId + email + paymentAmount + paymentType + installmentCount + currency + testMode + noInstallment + maxInstallment + basketItems + linkExpireDate + merchantSalt`
- **Delete Link**: `merchantId + linkId + merchantSalt`
- **Callback**: `merchantKey + token + status + reason + reasonCode + merchantOrderId + paymentAmount + currency + installmentCount + paymentType + cardMask + cardHolderName + cardIssuer + cardBrand + transactionId + testMode + basketItems + customerName + customerEmail + customerPhone + customerAddress + ipAddress + paymentDate + merchantSalt`

### 3. Hash Verification

Callback requests are verified using hash comparison:

```csharp
var concatenatedFields = ConcatenateFieldsForCallback(callback);
var expectedHash = GenerateToken(concatenatedFields);

if (callback.Hash != expectedHash)
{
    return (false, "Hash verification failed");
}
```

## 💾 Database Schema

### Payment Entity

```csharp
public class Payment
{
    public Guid Id { get; set; }
    public string OrderNumber { get; set; } = string.Empty;
    public Guid UserId { get; set; }
    public Guid? RestaurantId { get; set; }
    public Guid? OrderId { get; set; }
    public decimal Amount { get; set; }
    public string Currency { get; set; } = "TRY";
    public PaymentMethod PaymentMethod { get; set; } = PaymentMethod.PayTR;
    public PaymentStatus Status { get; set; } = PaymentStatus.Waiting;

    // PayTR specific fields
    public string? PayTRToken { get; set; }
    public string? PayTRTransactionId { get; set; }
    public string? PayTRMerchantOrderId { get; set; }
    public string? PayTRCallbackToken { get; set; }
    public string? PayTRPaymentLink { get; set; }
    public string? PayTRPaymentLinkId { get; set; }

    // Payment details
    public string? CardMask { get; set; }
    public string? InstallmentCount { get; set; }
    public string? BasketItems { get; set; }
    public string? CustomerEmail { get; set; }
    public string? CustomerPhone { get; set; }
    public string? CustomerName { get; set; }

    // Error information
    public string? ErrorMessage { get; set; }
    public string? ErrorCode { get; set; }

    // Timestamps
    public DateTime CreatedDateTime { get; set; } = DateTime.UtcNow;
    public DateTime LastUpdateDateTime { get; set; } = DateTime.UtcNow;
    public DateTime? PaymentDateTime { get; set; }

    // Navigation properties
    public User? User { get; set; }
    public Restaurant? Restaurant { get; set; }
    public Order? Order { get; set; }
}
```

### Payment Status Enum

```csharp
public enum PaymentStatus
{
    Waiting,
    Success,
    Failed,
    Cancelled,
    Refunded
}
```

### Payment Method Enum

```csharp
public enum PaymentMethod
{
    CreditCard,
    BankTransfer,
    PayTR
}
```

## 🔄 Payment Flow

### 1. Direct Payment Flow

1. **Client** sends payment request to `/api/Payments/direct-payment`
2. **PaymentService** creates payment record in database
3. **PayTRService** generates security token
4. **PayTRService** sends form-encoded request to PayTR API
5. **PayTR** processes payment and returns response
6. **PaymentService** updates payment record with response
7. **Client** receives payment result

### 2. Payment Link Flow

1. **Client** sends link creation request to `/api/Payments/create-link`
2. **PaymentService** creates payment record in database
3. **PayTRService** generates security token
4. **PayTRService** sends request to PayTR link creation API
5. **PayTR** creates payment link and returns URL + QR code
6. **PaymentService** updates payment record with link information
7. **Client** receives payment link and QR code

### 3. Callback Flow

1. **PayTR** sends webhook callback to `/api/Payments/callback`
2. **PayTRService** verifies hash for security
3. **PayTRService** finds payment record by order number
4. **PayTRService** updates payment status based on callback
5. **PaymentService** executes additional business logic
6. **PayTR** receives confirmation response

## 🛠️ Error Handling

### 1. Comprehensive Logging

All operations are logged with appropriate levels:

```csharp
_logger.LogInformation("Processing direct payment for order: {OrderId}", request.MerchantOrderId);
_logger.LogWarning("Direct payment failed for order: {OrderId}, Reason: {Reason}", request.MerchantOrderId, responseDto.ErrorMessage);
_logger.LogError(ex, "Error processing direct payment for order: {OrderId}", request.MerchantOrderId);
```

### 2. Graceful Error Responses

All endpoints return structured error responses:

```json
{
  "message_TR": "Ödeme işlemi başarısız",
  "message_EN": "Payment processing failed",
  "statusCode": "400",
  "data": "Detailed error message from PayTR"
}
```

### 3. Exception Handling

All services include try-catch blocks with proper error handling:

```csharp
try
{
    // Payment processing logic
}
catch (Exception ex)
{
    _logger.LogError(ex, "Error processing payment");
    return (false, $"Payment processing error: {ex.Message}", null);
}
```

## 🔧 Testing

### 1. Test Mode Configuration

Set `"TestMode": true` in appsettings.json for testing:

```json
{
  "PayTR": {
    "TestMode": true
  }
}
```

### 2. Test Card Numbers

Use PayTR's test card numbers for testing:

- **Visa**: 4111111111111111
- **MasterCard**: 5555555555554444
- **Expiry**: Any future date
- **CVC**: Any 3 digits

### 3. Test Scenarios

1. **Successful Payment**: Use valid test card details
2. **Failed Payment**: Use invalid card details
3. **Callback Testing**: Simulate PayTR callbacks
4. **Link Creation**: Test payment link generation
5. **Link Deletion**: Test payment link removal

## 📝 Usage Examples

### 1. Direct Payment Example

```csharp
var paymentRequest = new PaymentCreateDto
{
    UserId = Guid.Parse("user-guid"),
    Amount = 100.50m,
    CustomerEmail = "customer@example.com",
    CustomerName = "John Doe",
    BasketItems = "[{\"name\":\"Product 1\",\"price\":50.25,\"quantity\":2}]",
    CardHolderName = "JOHN DOE",
    CardNumber = "4111111111111111",
    CardExpireMonth = "12",
    CardExpireYear = "2025",
    CardCvc = "123"
};

var (success, message, response) = await _paymentService.ProcessDirectPaymentAsync(paymentRequest, "127.0.0.1");
```

### 2. Payment Link Example

```csharp
var linkRequest = new PaymentCreateDto
{
    UserId = Guid.Parse("user-guid"),
    Amount = 100.50m,
    CustomerEmail = "customer@example.com",
    CustomerName = "John Doe",
    BasketItems = "[{\"name\":\"Product 1\",\"price\":50.25,\"quantity\":2}]",
    LinkExpireDate = DateTime.UtcNow.AddDays(7).ToString("yyyy-MM-dd HH:mm:ss"),
    LinkDescription = "Payment for Order #123"
};

var (success, message, response) = await _paymentService.CreatePaymentLinkAsync(linkRequest, "127.0.0.1");
```

## 🚀 Deployment

### 1. Production Configuration

Update `appsettings.json` for production:

```json
{
  "PayTR": {
    "MerchantId": "your-production-merchant-id",
    "MerchantKey": "your-production-merchant-key",
    "MerchantSalt": "your-production-merchant-salt",
    "TestMode": false
  }
}
```

### 2. Environment Variables

For security, use environment variables:

```json
{
  "PayTR": {
    "MerchantId": "${PAYTR_MERCHANT_ID}",
    "MerchantKey": "${PAYTR_MERCHANT_KEY}",
    "MerchantSalt": "${PAYTR_MERCHANT_SALT}",
    "TestMode": "${PAYTR_TEST_MODE}"
  }
}
```

### 3. Webhook URL Configuration

Configure your PayTR webhook URL in PayTR merchant panel:

```
https://yourdomain.com/api/Payments/callback
```

## 🔒 Security Best Practices

1. **Never log sensitive data** (card numbers, CVC, etc.)
2. **Always verify callback hashes** before processing
3. **Use HTTPS** for all API communications
4. **Store sensitive configuration** in environment variables
5. **Implement rate limiting** for payment endpoints
6. **Monitor payment logs** for suspicious activity
7. **Regular security audits** of payment flows

## 📞 Support

For PayTR integration issues:

1. Check PayTR documentation: https://www.paytr.com/entegrasyon
2. Review application logs for detailed error messages
3. Verify configuration settings
4. Test with PayTR's test environment first
5. Contact PayTR support for API-specific issues

## 🔄 Migration

To add the Payment entity to your database:

```bash
cd api
dotnet ef migrations add AddPaymentEntity --project QR_Menu.Infrastructure --startup-project QR_Menu.Api
dotnet ef database update --project QR_Menu.Infrastructure --startup-project QR_Menu.Api
```

This integration provides a complete, secure, and production-ready PayTR payment gateway solution for your QR Menu API project.

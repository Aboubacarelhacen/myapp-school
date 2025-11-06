# QR_Menu Permission-Based Authorization System

## Overview

The QR_Menu system now implements a comprehensive, scalable permission-based authorization system designed for large-scale enterprise applications. This system provides fine-grained access control that is more secure and maintainable than simple role-based authorization.

## Architecture

### 1. **Permission System** (`QR_Menu.Domain.Common.Permissions`)

- Defines granular permissions for each module (Users, Restaurants, Licenses, etc.)
- Each permission represents a specific action (e.g., `users.view`, `restaurants.create`)
- Organized by modules for better maintainability

### 2. **Role System** (`QR_Menu.Domain.Common.Roles`)

- Defines system roles with predefined permission sets
- Roles: SuperAdmin, Manager, Owner, Dealer, Customer
- Each role has a specific set of permissions for their responsibilities

### 3. **Authorization Infrastructure** (`QR_Menu.Infrastructure.Authorization`)

- `PermissionRequirement`: Custom authorization requirement
- `PermissionHandler`: Handles permission validation
- `RequirePermissionAttribute`: Easy-to-use attribute for controllers

## Roles and Permissions

### SuperAdmin

- **Access**: Full system access
- **Use Case**: System administrators, technical support
- **Limitations**: Should be very limited users
- **Permissions**: All permissions in the system

### Manager

- **Access**: Business management without system administration
- **Can**: Manage users, restaurants, licenses, view all analytics
- **Cannot**: System settings, permission management
- **Use Case**: Business managers, operations team

### Owner

- **Access**: Own restaurants and related data
- **Can**: Manage own restaurants, menus, orders, view own analytics
- **Cannot**: Access other users' data, system-wide operations
- **Use Case**: Restaurant owners

### Dealer

- **Access**: Licensed restaurants and managed users
- **Can**: Manage licenses, licensed restaurants, limited user management
- **Cannot**: Access non-licensed restaurants, system administration
- **Use Case**: License dealers, regional managers

### Customer

- **Access**: Public restaurant data and own orders
- **Can**: View restaurants, place orders, view own order history
- **Cannot**: Access management features
- **Use Case**: End customers using the QR menu system

## Usage Examples

### Controller Authorization

```csharp
[RequirePermission(Permissions.Users.ViewAll)]
public async Task<ActionResult> GetAllUsers() { ... }

[RequirePermission(Permissions.Restaurants.Update)]
public async Task<ActionResult> UpdateRestaurant(Guid id) { ... }
```

### Checking Permissions in Code

```csharp
if (Roles.HasPermission(userRole, Permissions.Licenses.Create))
{
    // User can create licenses
}
```

## API Endpoints Structure

### Users Controller (`/api/users`)

- `GET /` - View all users (ViewAll permission)
- `GET /list` - Basic user list (View permission)
- `GET /{id}` - User details (ViewDetails permission)
- `GET /{id}/basic` - Basic user info (View permission)
- `POST /` - Create user (Create permission)
- `PUT /{id}` - Update user (Update permission)
- `DELETE /{id}` - Delete user (Delete permission)
- `GET /{id}/restaurants` - User's restaurants (Restaurants.View permission)
- `GET /{id}/licenses` - User's licenses (Licenses.View permission)
- `GET /owners` - Available owners (View permission)
- `GET /dealers` - Available dealers (View permission)
- `POST /bulk-status` - Bulk operations (BulkOperations permission)
- `GET /profile` - Current user profile (Authenticated)

### Restaurant Controller (`/api/restaurant`)

- `GET /` - All restaurants with admin filtering (ViewAll permission)
- `GET /list` - Basic restaurant list (View permission)
- `GET /my` - Own restaurants (ViewOwn permission)
- `GET /licensed` - Licensed restaurants (ViewLicensed permission)
- `GET /{id}` - Restaurant details (View permission)
- `GET /{id}/basic` - Basic restaurant info (Public)
- `POST /` - Create restaurant (Create permission)
- `PUT /{id}` - Update restaurant (Update permission)
- `PUT /{id}/my` - Update own restaurant (UpdateOwn permission)
- `DELETE /{id}` - Delete restaurant (Delete permission)
- `GET /{id}/licenses` - Restaurant licenses (Licenses.View permission)
- `GET /cities` - Distinct cities (View permission)
- `POST /bulk-status` - Bulk operations (BulkOperations permission)

### License Controller (`/api/license`)

- `GET /` - All licenses (ViewAll permission)
- `GET /my` - Own licenses (ViewOwn permission)
- `GET /{id}` - License details (View permission)
- `POST /` - Create license (Create permission)
- `PUT /{id}` - Update license (Update permission)
- `DELETE /{id}` - Delete license (Delete permission)
- `POST /{id}/extend` - Extend license (Extend permission)
- `POST /{id}/activate` - Activate license (Activate permission)
- `POST /{id}/deactivate` - Deactivate license (Deactivate permission)
- `GET /stats` - License statistics (Dashboard.ViewLicenseStats permission)

### Dashboard Controller (`/api/dashboard`)

- `GET /stats` - Full dashboard stats (ViewAdvanced permission)
- `GET /stats/basic` - Basic stats (ViewBasic permission)
- `GET /license-stats` - License analytics (ViewLicenseStats permission)
- `GET /user-stats` - User analytics (ViewUserStats permission)
- `GET /restaurant-stats` - Restaurant analytics (ViewRestaurantStats permission)
- `GET /financial-stats` - Financial data (ViewFinancials permission)

## Database Seeding

The system automatically seeds:

### Roles

- SuperAdmin, Manager, Owner, Dealer, Customer

### Initial Users

- **SuperAdmin**: `abouadmin@qrmenu.com` / `abou1234`
- **Manager**: `manager@qrmenu.com` / `Manager123!`
- **Demo Owner**: `owner@qrmenu.com` / `Owner123!`
- **Demo Dealer**: `dealer@qrmenu.com` / `Dealer123!`

## JWT Token Structure

The system generates comprehensive JWT tokens with:

- User identification claims
- All user roles
- User properties (isActive, emailConfirmed, etc.)
- 8-hour expiration for security

## Swagger Integration

- JWT authorization configured in Swagger
- "Authorize" button for easy token input
- All endpoints documented with required permissions
- Professional API documentation

## Security Features

1. **Fine-grained Permissions**: Each action has specific permission
2. **Role Hierarchy**: Clear separation of responsibilities
3. **Token Security**: Short-lived tokens, comprehensive claims
4. **Database Validation**: Real-time permission checking
5. **Lockout Protection**: Account lockout after failed attempts
6. **Email Verification**: Required for sensitive operations

## Best Practices for Large Projects

### 1. **Separation of Concerns**

- Each controller handles one domain
- Services handle business logic
- Authorization is declarative

### 2. **Scalability**

- Permission system is extensible
- Role permissions can be modified easily
- New permissions can be added without code changes

### 3. **Maintainability**

- Clear permission naming convention
- Comprehensive documentation
- Type-safe permission definitions

### 4. **Security**

- Principle of least privilege
- Regular token expiration
- Comprehensive audit trails

### 5. **Performance**

- Cached permission checking
- Efficient database queries
- Minimal permission overhead

## Migration from Simple Roles

The system maintains backward compatibility:

- Legacy `Role` property is preserved
- JWT tokens include both new and legacy role claims
- Existing role-based code continues to work

## Testing

### Test Users

Use the seeded users to test different permission levels:

1. **SuperAdmin** - Test all functionality
2. **Manager** - Test business operations
3. **Owner** - Test restaurant management
4. **Dealer** - Test license operations
5. **Customer** - Test public features

### Swagger Testing

1. Use login endpoint to get JWT token
2. Click "Authorize" in Swagger
3. Enter: `Bearer <your-token>`
4. Test endpoints based on user permissions

## Future Enhancements

1. **Dynamic Permissions**: Runtime permission modification
2. **Audit Logging**: Track permission usage
3. **Time-based Permissions**: Temporary access grants
4. **Resource-level Permissions**: Specific restaurant/license access
5. **API Rate Limiting**: Per-role rate limits
6. **Advanced Analytics**: Permission usage analytics

This system provides a solid foundation for enterprise-scale applications with room for future growth and customization.

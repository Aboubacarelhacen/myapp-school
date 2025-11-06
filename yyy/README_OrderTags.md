# OrderTags API Implementation

This document describes the implementation of the OrderTags functionality for the QR_Menu restaurant management system.

## Overview

OrderTags are used to categorize and customize orders and order items. They can have optional pricing and are associated with specific restaurants. Tags can be applied at both the order level (e.g., "Takeaway", "Dine-in") and item level (e.g., "No Onions", "Extra Cheese").

## Features Implemented

### 1. Domain Model

- **OrderTag Entity**: Added `Price` property (decimal, nullable) to support pricing for tags
- **TagType Enum**: Supports `OrderLevel` and `ItemLevel` tag types
- **Properties**: Name, Price, Description, TagType, IsActive, DisplayOrder, Color, Icon, and audit fields

### 2. API Endpoints

#### GET `/api/OrderTags/GetOrderTagsByRestaurantId`

- **Purpose**: Retrieve order tags for a specific restaurant
- **Parameters**:
  - `restaurantId` (required): Restaurant identifier
  - `search` (optional): Search by tag name
  - `active` (optional): Filter by active status
  - `tagType` (optional): Filter by tag type (OrderLevel/ItemLevel)
  - `pageNumber` & `pageSize` (optional): Pagination support
- **Permissions**: `Permissions.Menu.ViewOwn`
- **Response**: Paginated list of order tags

#### GET `/api/OrderTags/GetOrderTagById`

- **Purpose**: Retrieve a specific order tag by ID
- **Parameters**: `id` (required): Tag identifier
- **Permissions**: `Permissions.Menu.View`
- **Response**: Single order tag details

#### POST `/api/OrderTags/AddOrderTag`

- **Purpose**: Create a single order tag
- **Body**: `OrderTagCreateDto` with restaurant ID, name, price, and other properties
- **Permissions**: `Permissions.Menu.Create`
- **Response**: Created order tag details

#### POST `/api/OrderTags/BulkAddOrderTags`

- **Purpose**: Create multiple order tags in a single request
- **Body**: `BulkOrderTagCreateDto` with restaurant ID and list of tags
- **Permissions**: `Permissions.Menu.Create`
- **Response**: List of created tags and creation summary

#### PUT `/api/OrderTags/UpdateOrderTag`

- **Purpose**: Update an existing order tag
- **Parameters**: `id` (required): Tag identifier
- **Body**: `OrderTagUpdateDto` with properties to update
- **Permissions**: `Permissions.Menu.Update`
- **Response**: Updated order tag details

#### PUT `/api/OrderTags/BulkUpdateOrderTags`

- **Purpose**: Update multiple order tags in a single request
- **Body**: `BulkOrderTagUpdateDto` with list of tags to update
- **Permissions**: `Permissions.Menu.Update`
- **Response**: Update operation summary

#### DELETE `/api/OrderTags/DeleteOrderTag`

- **Purpose**: Delete an order tag
- **Parameters**: `id` (required): Tag identifier
- **Permissions**: `Permissions.Menu.Delete`
- **Response**: Success message
- **Note**: Tags cannot be deleted if they are in use by orders or order items

### 3. DTOs

#### OrderTagCreateDto

- RestaurantId, Name, Price, Description, TagType, IsActive, DisplayOrder, Color, Icon

#### OrderTagUpdateDto

- All properties are optional for partial updates

#### OrderTagReadDto

- Complete tag information including audit fields

#### Bulk DTOs

- `BulkOrderTagCreateDto`: For creating multiple tags
- `BulkOrderTagUpdateDto`: For updating multiple tags
- `OrderTagUpdateItemDto`: Individual tag update item

### 4. Service Layer

#### OrderTagsService

- **CRUD Operations**: Create, Read, Update, Delete
- **Bulk Operations**: Bulk create and update support
- **Validation**: Duplicate name checking, restaurant existence validation
- **Business Logic**: Prevents deletion of tags in use

### 5. Authorization

- **Managers**: Can access all restaurants and tags
- **Owners/Dealers**: Can only access their own restaurants and associated tags
- **Permission-based**: Uses the existing permission system

### 6. Database

- **Migration**: `AddPriceToOrderTag` adds the Price column
- **Precision**: Price field uses `numeric(18,2)` for currency precision
- **Indexes**: Existing indexes for performance optimization

## Usage Examples

### Creating a Single Tag

```json
POST /api/OrderTags/AddOrderTag
{
  "restaurantId": "123e4567-e89b-12d3-a456-426614174000",
  "name": "Extra Cheese",
  "price": 2.50,
  "description": "Add extra cheese to the item",
  "tagType": 1,
  "isActive": true,
  "displayOrder": 1,
  "color": "#FFD700",
  "icon": "🧀"
}
```

### Bulk Creating Tags

```json
POST /api/OrderTags/BulkAddOrderTags
{
  "restaurantId": "123e4567-e89b-12d3-a456-426614174000",
  "tags": [
    {
      "name": "No Onions",
      "price": 0.00,
      "tagType": 1,
      "color": "#DC3545"
    },
    {
      "name": "Spicy",
      "price": 1.00,
      "tagType": 1,
      "color": "#FF4500"
    }
  ]
}
```

### Updating a Tag

```json
PUT /api/OrderTags/UpdateOrderTag?id=456e7890-e89b-12d3-a456-426614174000
{
  "price": 3.00,
  "isActive": false
}
```

## Technical Details

### Architecture

- Follows Clean Architecture principles
- Uses Repository pattern through Entity Framework
- Implements CQRS pattern with separate DTOs for read/write operations
- Follows established project patterns for consistency

### Performance

- Pagination support for large datasets
- Database indexes for common query patterns
- Efficient bulk operations with transaction support

### Security

- JWT-based authentication
- Role-based access control
- Restaurant-level data isolation
- Input validation and sanitization

## Future Enhancements

1. **Tag Categories**: Group tags by category (e.g., "Toppings", "Cooking Preferences")
2. **Tag Templates**: Predefined tag sets for common restaurant types
3. **Tag Analytics**: Usage statistics and reporting
4. **Tag Inheritance**: Default tags for new restaurants based on type
5. **Tag Localization**: Multi-language support for tag names and descriptions

## Testing

The implementation includes comprehensive validation and error handling:

- Duplicate name prevention
- Restaurant ownership validation
- Tag usage dependency checking
- Bulk operation error reporting
- Proper HTTP status codes and error messages

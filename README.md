# Real Estate Listing Search

## Requirements
- Ruby 3.x
- PostgreSQL

## Setup
1. **Install Dependencies**: 
   `bundle install`

2. **Database Configuration (Encrypted Secrets)**:
   This project uses Rails Encrypted Credentials for database settings. 
   To edit or view: `EDITOR="nano" bin/rails credentials:edit`
   *(Ensure `config/master.key` is present)*.

3. **Database Initialization**: 
   `bin/rails db:prepare` (Creates, migrates, and seeds realistic property data)

4. **Start Server**: 
   `bin/rails s`

5. **Visit**: 
   `http://localhost:3000`

## Features
- **Advanced Search**: Filter by suburb, price range, beds, baths, property type, and keyword. Logic is encapsulated in a dedicated `PropertyQuery` object.
- **Service Architecture**: Controller logic is delegated to `PropertyService` for better scalability and testing.
- **Admin Role**: Append `?admin=true` to any URL to see internal metadata (e.g., internal status notes).
- **Data Security**: `PropertySerializer` ensures sensitive data is stripped from JSON responses for non-admin users.
- **Pagination**: Results are paginated (9 per page) using Kaminari.
- **API**: Full REST support. Append `.json` to any property URL to get a JSON response.

## Example API Calls
- `GET /properties.json?suburb=Northside&price_min=500000`
- `GET /properties/1.json?admin=true`

## Testing
Comprehensive test suite including Model, Query, Service, Serializer, and Request specs.
```bash
bundle exec rspec

# Grocery App - Smart Shopping Assistant

A comprehensive grocery management application with responsive design, user authentication, and smart features powered by AI.

## Features

### 🔐 Authentication System
- User sign-in/sign-up with email and password
- Session management with JWT tokens
- Social login support (Google, Apple)
- Password reset functionality
- User profile management

### 📱 Responsive Design
- **Mobile**: Full-screen layout with bottom navigation
- **Tablet**: Device frame with optimized spacing
- **Desktop**: Sidebar navigation with gradient background
- **Large Desktop**: Expanded content area
- Dark mode support
- Touch-friendly interactions

### 🛒 Shopping Lists
- Create and manage multiple shopping lists
- Add items with quantities and categories
- Mark items as purchased
- Smart categorization and sorting
- Search and filter functionality

### 📦 Pantry Stock Management
- Track inventory with expiry dates
- Visual freshness indicators
- Storage location management
- Expiry notifications
- Restock suggestions

### 📸 Photo Recognition
- Capture photos of groceries
- AI-powered item identification
- Automatic item addition to stock
- Barcode scanning support

### 💰 Expense Tracking
- Record shopping expenses
- Visual spending charts
- Store-wise expense tracking
- Budget analysis and savings suggestions

### 🏪 Store Management
- Find nearby grocery stores
- Store information and directions
- Delivery availability
- Specialty store search

### 🤖 AI-Powered Features
- Recipe suggestions based on shopping list
- Health analysis of food choices
- Smart list sorting and categorization
- Spoilage awareness and tips
- Spending analysis and savings recommendations

## Database Schema

The application uses a comprehensive MySQL database with the following main tables:

- **users**: User account information
- **shopping_lists**: User's shopping lists
- **shopping_list_items**: Items in shopping lists
- **pantry_stock**: User's pantry inventory
- **expenses**: Shopping expense records
- **stores**: Grocery store information
- **categories**: Item categories
- **items**: Product catalog
- **user_sessions**: Authentication sessions

## File Structure

```
ideachat/
├── index.html          # Main application interface
├── signin.html         # Sign-in page
├── database.sql        # Database schema
├── database-api.js     # API wrapper and mock data
└── README.md          # This file
```

## Getting Started

### 1. Database Setup
```sql
-- Run the database.sql file to create the database schema
mysql -u root -p < database.sql
```

### 2. Development Mode
1. Open `signin.html` in your browser
2. Use demo credentials:
   - Email: `demo@groceryapp.com`
   - Password: `demo123`
3. The app will work with mock data for development

### 3. Production Setup
1. Set up a backend API server
2. Update the `baseURL` in `database-api.js`
3. Implement the API endpoints as defined in the DatabaseAPI class
4. Configure authentication and session management

## API Endpoints

### Authentication
- `POST /api/auth/signin` - User sign in
- `POST /api/auth/signup` - User registration
- `POST /api/auth/signout` - User sign out
- `POST /api/auth/refresh` - Refresh session token

### User Management
- `GET /api/user/profile` - Get user profile
- `PUT /api/user/profile` - Update user profile
- `GET /api/user/preferences` - Get user preferences
- `PUT /api/user/preferences` - Update user preferences

### Shopping Lists
- `GET /api/shopping-lists` - Get user's shopping lists
- `POST /api/shopping-lists` - Create new shopping list
- `PUT /api/shopping-lists/:id` - Update shopping list
- `DELETE /api/shopping-lists/:id` - Delete shopping list

### Shopping List Items
- `GET /api/shopping-lists/:id/items` - Get list items
- `POST /api/shopping-lists/:id/items` - Add item to list
- `PUT /api/shopping-lists/:id/items/:itemId` - Update list item
- `DELETE /api/shopping-lists/:id/items/:itemId` - Remove item from list

### Pantry Stock
- `GET /api/pantry-stock` - Get pantry inventory
- `POST /api/pantry-stock` - Add item to pantry
- `PUT /api/pantry-stock/:id` - Update pantry item
- `DELETE /api/pantry-stock/:id` - Remove item from pantry

### Expenses
- `GET /api/expenses` - Get expense records
- `POST /api/expenses` - Add expense record
- `PUT /api/expenses/:id` - Update expense record
- `DELETE /api/expenses/:id` - Delete expense record

### Stores
- `GET /api/stores` - Get stores
- `GET /api/stores/:id` - Get store details
- `POST /api/user/stores` - Add store to user's list
- `DELETE /api/user/stores/:id` - Remove store from user's list

### AI Features
- `POST /api/ai/identify` - Identify items from photo
- `POST /api/ai/recipes` - Get recipe suggestions
- `POST /api/ai/health` - Get health analysis
- `POST /api/ai/sort` - Get smart sorting suggestions

## Technology Stack

### Frontend
- **HTML5**: Semantic markup
- **CSS3**: Responsive design with Flexbox/Grid
- **JavaScript (ES6+)**: Modern JavaScript features
- **Tailwind CSS**: Utility-first CSS framework
- **Lucide Icons**: Beautiful icon library

### Backend (Recommended)
- **Node.js**: Runtime environment
- **Express.js**: Web framework
- **MySQL**: Database
- **JWT**: Authentication tokens
- **Multer**: File upload handling
- **Bcrypt**: Password hashing

### AI/ML Services
- **Google Vision API**: Image recognition
- **OpenAI GPT**: Natural language processing
- **Custom ML models**: Item classification

## Browser Support

- Chrome 90+
- Firefox 88+
- Safari 14+
- Edge 90+
- Mobile browsers (iOS Safari, Chrome Mobile)

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please contact:
- Email: support@groceryapp.com
- Documentation: [Link to documentation]
- Issues: [Link to issue tracker]

## Roadmap

### Version 2.0
- [ ] Real-time collaboration on shopping lists
- [ ] Voice commands and speech recognition
- [ ] Advanced analytics and insights
- [ ] Integration with smart home devices
- [ ] Multi-language support

### Version 3.0
- [ ] AR shopping assistance
- [ ] Blockchain-based loyalty programs
- [ ] IoT integration for smart fridges
- [ ] Advanced AI meal planning
- [ ] Social features and sharing


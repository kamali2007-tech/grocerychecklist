// Database API for Grocery App
// This file contains mock database operations and API calls

class DatabaseAPI {
    constructor() {
        this.baseURL = 'http://localhost:3000/api'; // Replace with actual API URL
        this.sessionToken = localStorage.getItem('sessionToken');
    }

    // Set session token for authenticated requests
    setSessionToken(token) {
        this.sessionToken = token;
        localStorage.setItem('sessionToken', token);
    }

    // Generic API request method
    async request(endpoint, options = {}) {
        const url = `${this.baseURL}${endpoint}`;
        const config = {
            headers: {
                'Content-Type': 'application/json',
                ...(this.sessionToken && { 'Authorization': `Bearer ${this.sessionToken}` })
            },
            ...options
        };

        try {
            const response = await fetch(url, config);
            const data = await response.json();
            
            if (!response.ok) {
                throw new Error(data.message || 'API request failed');
            }
            
            return data;
        } catch (error) {
            console.error('API request error:', error);
            throw error;
        }
    }

    // Authentication methods
    async signIn(email, password) {
        return this.request('/auth/signin', {
            method: 'POST',
            body: JSON.stringify({ email, password })
        });
    }

    async signUp(userData) {
        return this.request('/auth/signup', {
            method: 'POST',
            body: JSON.stringify(userData)
        });
    }

    async signOut() {
        return this.request('/auth/signout', {
            method: 'POST'
        });
    }

    async refreshToken() {
        return this.request('/auth/refresh', {
            method: 'POST'
        });
    }

    // User methods
    async getUserProfile() {
        return this.request('/user/profile');
    }

    async updateUserProfile(userData) {
        return this.request('/user/profile', {
            method: 'PUT',
            body: JSON.stringify(userData)
        });
    }

    async getUserPreferences() {
        return this.request('/user/preferences');
    }

    async updateUserPreferences(preferences) {
        return this.request('/user/preferences', {
            method: 'PUT',
            body: JSON.stringify(preferences)
        });
    }

    // Shopping lists methods
    async getShoppingLists() {
        return this.request('/shopping-lists');
    }

    async getShoppingList(id) {
        return this.request(`/shopping-lists/${id}`);
    }

    async createShoppingList(listData) {
        return this.request('/shopping-lists', {
            method: 'POST',
            body: JSON.stringify(listData)
        });
    }

    async updateShoppingList(id, listData) {
        return this.request(`/shopping-lists/${id}`, {
            method: 'PUT',
            body: JSON.stringify(listData)
        });
    }

    async deleteShoppingList(id) {
        return this.request(`/shopping-lists/${id}`, {
            method: 'DELETE'
        });
    }

    // Shopping list items methods
    async getShoppingListItems(listId) {
        return this.request(`/shopping-lists/${listId}/items`);
    }

    async addShoppingListItem(listId, itemData) {
        return this.request(`/shopping-lists/${listId}/items`, {
            method: 'POST',
            body: JSON.stringify(itemData)
        });
    }

    async updateShoppingListItem(listId, itemId, itemData) {
        return this.request(`/shopping-lists/${listId}/items/${itemId}`, {
            method: 'PUT',
            body: JSON.stringify(itemData)
        });
    }

    async deleteShoppingListItem(listId, itemId) {
        return this.request(`/shopping-lists/${listId}/items/${itemId}`, {
            method: 'DELETE'
        });
    }

    // Pantry stock methods
    async getPantryStock() {
        return this.request('/pantry-stock');
    }

    async addPantryItem(itemData) {
        return this.request('/pantry-stock', {
            method: 'POST',
            body: JSON.stringify(itemData)
        });
    }

    async updatePantryItem(id, itemData) {
        return this.request(`/pantry-stock/${id}`, {
            method: 'PUT',
            body: JSON.stringify(itemData)
        });
    }

    async deletePantryItem(id) {
        return this.request(`/pantry-stock/${id}`, {
            method: 'DELETE'
        });
    }

    // Expenses methods
    async getExpenses(filters = {}) {
        const queryParams = new URLSearchParams(filters);
        return this.request(`/expenses?${queryParams}`);
    }

    async addExpense(expenseData) {
        return this.request('/expenses', {
            method: 'POST',
            body: JSON.stringify(expenseData)
        });
    }

    async updateExpense(id, expenseData) {
        return this.request(`/expenses/${id}`, {
            method: 'PUT',
            body: JSON.stringify(expenseData)
        });
    }

    async deleteExpense(id) {
        return this.request(`/expenses/${id}`, {
            method: 'DELETE'
        });
    }

    // Stores methods
    async getStores(filters = {}) {
        const queryParams = new URLSearchParams(filters);
        return this.request(`/stores?${queryParams}`);
    }

    async getStore(id) {
        return this.request(`/stores/${id}`);
    }

    async addUserStore(storeId) {
        return this.request('/user/stores', {
            method: 'POST',
            body: JSON.stringify({ storeId })
        });
    }

    async removeUserStore(storeId) {
        return this.request(`/user/stores/${storeId}`, {
            method: 'DELETE'
        });
    }

    // Items and categories methods
    async getCategories() {
        return this.request('/categories');
    }

    async getItems(filters = {}) {
        const queryParams = new URLSearchParams(filters);
        return this.request(`/items?${queryParams}`);
    }

    async searchItems(query) {
        return this.request(`/items/search?q=${encodeURIComponent(query)}`);
    }

    // Photo recognition methods
    async identifyItems(imageData) {
        return this.request('/ai/identify', {
            method: 'POST',
            body: JSON.stringify({ image: imageData })
        });
    }

    async getRecipeSuggestions(items) {
        return this.request('/ai/recipes', {
            method: 'POST',
            body: JSON.stringify({ items })
        });
    }

    async getHealthAnalysis(items) {
        return this.request('/ai/health', {
            method: 'POST',
            body: JSON.stringify({ items })
        });
    }

    async getSmartSorting(items) {
        return this.request('/ai/sort', {
            method: 'POST',
            body: JSON.stringify({ items })
        });
    }

    // Mock data for development
    getMockData() {
        return {
            users: [
                {
                    id: 1,
                    username: 'demo_user',
                    email: 'demo@groceryapp.com',
                    firstName: 'Demo',
                    lastName: 'User',
                    phone: '+1-555-0123',
                    profileImage: null,
                    createdAt: '2025-01-01T00:00:00Z',
                    isActive: true
                }
            ],
            shoppingLists: [
                {
                    id: 1,
                    userId: 1,
                    name: 'Weekly Groceries',
                    description: 'Regular weekly shopping list',
                    isActive: true,
                    createdAt: '2025-01-01T00:00:00Z'
                }
            ],
            shoppingListItems: [
                {
                    id: 1,
                    shoppingListId: 1,
                    itemId: 1,
                    customName: 'Apples',
                    quantity: '5',
                    unit: 'pieces',
                    isPurchased: false,
                    priority: 'medium',
                    addedAt: '2025-01-01T00:00:00Z'
                }
            ],
            pantryStock: [
                {
                    id: 1,
                    userId: 1,
                    itemId: 1,
                    customName: 'Apples',
                    quantity: 3,
                    unit: 'pieces',
                    purchaseDate: '2025-01-01',
                    expiryDate: '2025-01-08',
                    storageLocation: 'Fridge',
                    isExpired: false
                }
            ],
            expenses: [
                {
                    id: 1,
                    userId: 1,
                    storeId: 1,
                    amount: 45.50,
                    currency: 'USD',
                    purchaseDate: '2025-01-01',
                    notes: 'Weekly grocery shopping'
                }
            ],
            stores: [
                {
                    id: 1,
                    name: 'City Market',
                    address: '123 Main St',
                    city: 'Chennai',
                    state: 'Tamil Nadu',
                    zipCode: '600001',
                    phone: '+91-44-1234-5678',
                    latitude: 13.0827,
                    longitude: 80.2707,
                    isActive: true
                }
            ],
            categories: [
                {
                    id: 1,
                    name: 'Produce',
                    description: 'Fresh fruits and vegetables',
                    icon: 'apple',
                    color: '#10B981'
                }
            ],
            items: [
                {
                    id: 1,
                    name: 'Apples',
                    categoryId: 1,
                    description: 'Fresh red apples',
                    barcode: '1234567890123'
                }
            ]
        };
    }
}

// Create global instance
window.DatabaseAPI = new DatabaseAPI();

// Export for module systems
if (typeof module !== 'undefined' && module.exports) {
    module.exports = DatabaseAPI;
}


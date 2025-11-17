# Lixnet Mobile App Development TODO

## Phase 1: Core API Integration ✅ COMPLETED
1. **Implement ApiService Class** ✅
   - Create authentication methods (login, register, logout) ✅
   - Add product fetching methods (getProducts, getProductById, searchProducts) ✅
   - Implement cart operations (addToCart, removeFromCart, getCart, clearCart) ✅
   - Add order management (createOrder, getOrders, getOrderById) ✅
   - Include user profile methods (getProfile, updateProfile) ✅

2. **Add State Management** ✅
   - Choose and implement state management solution (Provider recommended) ✅
   - Create AuthProvider for user authentication state ✅
   - Create CartProvider for cart management ✅
   - Create ProductProvider for product data ✅

3. **Authentication Flow** ✅
   - Connect login/register forms to API ✅
   - Implement token storage using shared_preferences ✅
   - Add authentication guards for protected routes ✅
   - Handle token refresh and expiration ✅

## Phase 2: Product & Cart Features 🔄 IN PROGRESS
4. **Dynamic Product Loading** ✅
   - Replace hardcoded products with API data ✅
   - Implement product list with pagination ✅
   - Add pull-to-refresh functionality ✅
   - Create product details page ✅

5. **Search & Filtering** 🔄 PARTIAL
   - Implement search functionality ⏳
   - Add category filtering ✅ (UI ready, backend integration pending)
   - Add price range filtering ⏳
   - Add sorting options (price, rating, popularity) ⏳

6. **Cart Implementation** ✅
   - Connect cart UI to CartProvider ✅
   - Implement add/remove/update cart items ✅
   - Add cart persistence across app sessions ✅
   - Create cart summary widget ✅
   - Create dedicated cart page ✅

## Phase 2.5: Image Support ✅
- Add product image display in ProductCard ✅
- Add product image display in CartItemCard ✅
- Add product image display in ProductDetailsPage ✅

## Phase 3: Payment Integration
7. **Mobile Payment Setup**
   - Integrate Pesapal mobile SDK
   - Create payment service for mobile
   - Implement secure payment flow
   - Add payment status tracking

8. **Checkout Process**
   - Create checkout page with order summary
   - Add shipping/billing address forms
   - Implement payment method selection
   - Add order confirmation page

## Phase 4: Advanced Features
9. **User Profile Management**
   - Create profile page
   - Add order history view
   - Implement profile editing
   - Add logout functionality

10. **Push Notifications**
    - Set up Firebase Cloud Messaging
    - Implement notification permissions
    - Add order status notifications
    - Create notification settings

11. **Offline Support**
    - Implement offline data caching
    - Add offline queue for failed requests
    - Create offline indicators
    - Sync data when online

12. **UI/UX Enhancements**
    - Add loading states for all async operations
    - Implement proper error handling UI
    - Add skeleton loaders
    - Improve responsive design

## Phase 5: Testing & Optimization
13. **Testing**
    - Unit tests for services and providers
    - Widget tests for UI components
    - Integration tests for API calls
    - End-to-end testing for critical flows

14. **Performance Optimization**
    - Implement image caching
    - Add lazy loading for lists
    - Optimize bundle size
    - Add performance monitoring

## Database Integration Notes
- Mobile app will use the same Laravel database
- All API endpoints already exist in the web app
- Authentication uses same user table
- Products, orders, cart data shared between web and mobile
- Ensure mobile API calls include proper authentication headers

## Dependencies to Add
- provider: ^6.1.1 (state management)
- http: ^1.2.1 (already added)
- shared_preferences: ^2.2.3 (already added)
- firebase_messaging: ^14.7.10 (for push notifications)
- cached_network_image: ^3.3.0 (for image caching)
- flutter_secure_storage: ^9.0.0 (for secure token storage)

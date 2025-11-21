# TODO: Move Cart to Bottom Left and Improve Design

- [x] Remove cart IconButton from AppBar actions in order_home_page.dart
- [x] Wrap Scaffold body in Stack to allow positioning
- [x] Add Positioned widget for cart icon at bottom left corner
- [x] Enhance cart design: use Container with rounded corners, background color, padding for eye comfort and clarity
- [x] Test the changes by running the app

# TODO: Add Discount Features and Enhance Category Selection

- [x] Add getDiscountedPrice method to MenuModel (already implemented)
- [x] Update MenuCard to display discounted price with red color for distinction
- [x] Add selectedCategory to OrderState and selectCategory method to OrderCubit
- [x] Update OrderHomePage to use Cubit for category selection, hardcode categories to ["Makanan", "Minuman"]
- [x] Test category selection via Cubit and discounted price display
- [x] Update TODO.md with completed steps

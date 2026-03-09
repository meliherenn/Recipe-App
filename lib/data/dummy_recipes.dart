import '../models/recipe_model.dart';

final List<Map<String, dynamic>> dummyCategories = [
  {'name': 'Breakfast', 'icon': '🍳'},
  {'name': 'Lunch', 'icon': '🍱'},
  {'name': 'Dinner', 'icon': '🍽️'},
  {'name': 'Dessert', 'icon': '🍰'},
  {'name': 'Drinks', 'icon': '🍹'},
  {'name': 'Healthy', 'icon': '🥗'},
  {'name': 'Fast Food', 'icon': '🍔'},
  {'name': 'Vegan', 'icon': '🌿'},
];

final List<Recipe> dummyRecipes = [
  Recipe(
    id: '1',
    title: 'Avocado Toast with Egg',
    description: 'A healthy and delicious breakfast option packed with proteins and healthy fats.',
    imageUrl: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=800&q=80',
    category: 'Breakfast',
    cookingTime: 15,
    difficulty: 'Easy',
    rating: 4.8,
    servings: 1,
    ingredients: [
      '2 slices of whole wheat bread',
      '1 ripe avocado',
      '2 eggs',
      'Salt and pepper',
      'Chili flakes (optional)',
      '1 tsp olive oil'
    ],
    steps: [
      'Toast your bread slices until golden brown.',
      'Mash the avocado in a bowl with a pinch of salt and pepper.',
      'Fry or poach the eggs to your liking.',
      'Spread the avocado evenly on the toast.',
      'Top with the eggs and sprinkle with chili flakes.'
    ],
  ),
  Recipe(
    id: '2',
    title: 'Classic Margherita Pizza',
    description: 'Authentic Italian pizza with fresh tomatoes, mozzarella, and basil.',
    imageUrl: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=800&q=80',
    category: 'Dinner',
    cookingTime: 45,
    difficulty: 'Medium',
    rating: 4.9,
    servings: 2,
    ingredients: [
      '1 pizza dough',
      '1/2 cup tomato sauce',
      '1 cup fresh mozzarella',
      'Handful of fresh basil leaves',
      '1 tbsp olive oil'
    ],
    steps: [
      'Preheat your oven to its maximum temperature.',
      'Roll out the pizza dough on a floured surface.',
      'Spread tomato sauce evenly over the dough.',
      'Tear the mozzarella and scatter it on top.',
      'Bake for 10-12 minutes until crust is golden and cheese is bubbly.',
      'Garnish with fresh basil and a drizzle of olive oil before serving.'
    ],
  ),
  Recipe(
    id: '3',
    title: 'Berry Smoothie Bowl',
    description: 'Refreshing and antioxidant-rich berry smoothie bowl topped with granola.',
    imageUrl: 'https://images.unsplash.com/photo-1494597564530-871f2b93ac55?w=800&q=80',
    category: 'Healthy',
    cookingTime: 10,
    difficulty: 'Easy',
    rating: 4.7,
    servings: 1,
    ingredients: [
      '1 cup frozen mixed berries',
      '1/2 frozen banana',
      '1/2 cup almond milk',
      '1 tbsp chia seeds',
      '1/4 cup granola',
      'Fresh fruit for topping'
    ],
    steps: [
      'Blend frozen berries, banana, and almond milk until smooth and thick.',
      'Pour the smoothie into a bowl.',
      'Top generously with chia seeds, granola, and fresh fruits.',
      'Serve immediately.'
    ],
  ),
  Recipe(
    id: '4',
    title: 'Vegan Buddha Bowl',
    description: 'Nutrient-packed bowl with roasted veggies, quinoa, and tahini dressing.',
    imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800&q=80',
    category: 'Vegan',
    cookingTime: 35,
    difficulty: 'Medium',
    rating: 4.6,
    servings: 2,
    ingredients: [
      '1 cup quinoa',
      '1 sweet potato, diced',
      '1 cup broccoli florets',
      '1 cup chickpeas (canned)',
      '2 tbsp tahini',
      '1 tbsp lemon juice',
      'Olive oil'
    ],
    steps: [
      'Preheat oven to 400°F (200°C).',
      'Toss sweet potato and broccoli with olive oil, salt, and pepper. Roast for 25 mins.',
      'Cook quinoa according to package instructions.',
      'Whisk tahini, lemon juice, and a splash of warm water to make the dressing.',
      'Assemble the bowls with quinoa, roasted veggies, and chickpeas.',
      'Drizzle with the tahini dressing.'
    ],
  ),
  Recipe(
    id: '5',
    title: 'Decadent Chocolate Cake',
    description: 'Moist and rich chocolate cake with a creamy chocolate frosting.',
    imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=800&q=80',
    category: 'Dessert',
    cookingTime: 60,
    difficulty: 'Hard',
    rating: 5.0,
    servings: 8,
    ingredients: [
      '2 cups all-purpose flour',
      '3/4 cup cocoa powder',
      '2 cups sugar',
      '2 tsp baking soda',
      '1 tsp salt',
      '1 cup buttermilk',
      '1/2 cup vegetable oil',
      '2 large eggs',
      '1 cup hot water'
    ],
    steps: [
      'Preheat oven to 350°F (175°C) and grease two 9-inch cake pans.',
      'Mix all dry ingredients in a large bowl.',
      'Add buttermilk, oil, and eggs; beat until smooth.',
      'Gradually stir in the hot water.',
      'Divide batter evenly into the prepared pans.',
      'Bake for 30-35 minutes or until a toothpick comes out clean.'
    ],
  ),
  Recipe(
    id: '6',
    title: 'Juicy Beef Burger',
    description: 'Classic American cheeseburger with a juicy patty, crisp lettuce, and special sauce.',
    imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800&q=80',
    category: 'Fast Food',
    cookingTime: 20,
    difficulty: 'Medium',
    rating: 4.8,
    servings: 2,
    ingredients: [
      '1 lb ground beef (80/20)',
      '2 brioche buns',
      '2 slices cheddar cheese',
      'Lettuce and tomato slices',
      'Salt and pepper',
      '2 tbsp mayo',
      '1 tbsp ketchup'
    ],
    steps: [
      'Form ground beef into two patties and season generously with salt and pepper.',
      'Grill or pan-fry the patties over high heat for about 3-4 minutes per side.',
      'Add a slice of cheese in the last minute of cooking to melt.',
      'Toast the brioche buns.',
      'Mix mayo and ketchup for the sauce.',
      'Assemble the burger: bun, sauce, lettuce, tomato, patty, top bun.'
    ],
  ),
  Recipe(
    id: '7',
    title: 'Iced Matcha Latte',
    description: 'A refreshing and energizing cold drink made with premium matcha tea.',
    imageUrl: 'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?w=800&q=80',
    category: 'Drinks',
    cookingTime: 5,
    difficulty: 'Easy',
    rating: 4.5,
    servings: 1,
    ingredients: [
      '1 tsp ceremonial grade matcha powder',
      '2 oz warm water (not boiling)',
      '1 cup milk (oat or almond preferred)',
      'Ice cubes',
      '1 tsp honey or maple syrup (optional)'
    ],
    steps: [
      'Sift the matcha powder into a bowl to prevent clumps.',
      'Add the warm water and whisk vigorously until frothy.',
      'Fill a glass with ice cubes.',
      'Pour the milk over the ice.',
      'Gently pour the matcha over the milk.'
    ],
  ),
  Recipe(
    id: '8',
    title: 'Grilled Salmon Bowl',
    description: 'Perfectly grilled salmon served over rice with fresh vegetables.',
    imageUrl: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=800&q=80',
    category: 'Lunch',
    cookingTime: 25,
    difficulty: 'Medium',
    rating: 4.9,
    servings: 2,
    ingredients: [
      '2 salmon fillets',
      '1 cup rice',
      '1/2 cucumber, sliced',
      '1 avocado, sliced',
      '2 tbsp soy sauce',
      '1 tbsp sesame oil'
    ],
    steps: [
      'Cook the rice according to package instructions.',
      'Marinate salmon in soy sauce and sesame oil for 10 minutes.',
      'Grill the salmon for 4-5 minutes per side until cooked through.',
      'Assemble the bowls with rice, salmon, cucumber, and avocado.',
      'Garnish with sesame seeds.'
    ],
  ),
];

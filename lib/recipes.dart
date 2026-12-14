// Generated from the original Ahl Masr Restaurant recipe data.
// 55 Egyptian recipes with Arabic and English names.
// Each step is the emoji shown to the player; tap them in order.

class RecipeDef {
  final String id;
  final String ar;
  final String en;
  final List<String> steps;
  final int price;
  final int level;
  const RecipeDef(this.id, this.ar, this.en, this.steps, this.price, this.level);

  String name(bool arabic) => arabic ? ar : en;

  int get seconds => 10 + steps.length * 4;
}

const List<RecipeDef> kRecipes = <RecipeDef>[
  RecipeDef('foul_baladi', 'طبق فول بالسمنة البلدي', 'Fava Beans with Country Ghee', <String>['🫘', '🫗', '🧈', '🍋'], 18, 1),
  RecipeDef('taameya_platter', 'طبق طعمية سخنة بالسمسم', 'Hot Sesame Falafel Platter', <String>['🥬', '🌾', '🔥', '🍅'], 20, 1),
  RecipeDef('crispy_fries', 'بطاطس محمرة بالكاتشب والمايونيز والشيدر', 'Crispy Fries with Ketchup, Mayo & Cheddar', <String>['🔪', '🍟', '🍅', '🧀'], 18, 1),
  RecipeDef('shakshouka_masri', 'شكشوكة مصرية بالسمنة البلدي', 'Egyptian Shakshouka with Country Ghee', <String>['🧈', '🍅', '🥚', '🌿'], 16, 3),
  RecipeDef('coffee_mazbout', 'قهوة تركي مظبوط بوش تقيل', 'Turkish Coffee, Just Right & Frothy', <String>['💧', '🫘', '🥄', '☕'], 18, 1),
  RecipeDef('coffee_ziyada', 'قهوة بسكر زيادة بوش كريمي', 'Sweet Turkish Coffee with Creamy Foam', <String>['💧', '🫘', '🍬', '☕'], 16, 3),
  RecipeDef('coffee_sada', 'قهوة سادة للمزاج العالي', 'Sugar-Free Coffee for a Pure Mood', <String>['💧', '🫘', '☕'], 16, 3),
  RecipeDef('shay_bel_laban', 'شاي بلبن مصري بالنعناع', 'Egyptian Tea with Milk & Mint', <String>['🫖', '🥛', '🥄', '🌿'], 16, 1),
  RecipeDef('sahlab_nuts', 'سحلب ساخن بالمكسرات والقرفة', 'Hot Sahlab with Nuts & Cinnamon', <String>['🥛', '🥣', '🥥', '🥜'], 16, 3),
  RecipeDef('fresh_mango_karkadeh', 'عصير مانجو عويس وكركديه أسواني', 'Fresh Mango & Aswan Hibiscus Juice', <String>['🧊', '🌺', '🥭', '🌿'], 22, 1),
  RecipeDef('koshary_mahrousa', 'كشري أهل مصر الملكي (7 طبقات خطوة بخطوة)', 'Ahl Masr Royal Koshary (7 layers, step by step)', <String>['🍚', '🍝', '🫘', '🍅', '🌶️', '🟡', '🧅'], 35, 3),
  RecipeDef('hamam_mahshi', 'حمام محشي بالفريك البلدي', 'Stuffed Pigeon with Country Freekeh', <String>['🌾', '🕊️', '🔥', '🌿'], 35, 3),
  RecipeDef('kebab_kofta', 'مشويات كباب وكفتة الحاتي على الفحم', 'Charcoal Kebab & Kofta Platter', <String>['🌿', '🍢', '🔥', '🥗'], 35, 3),
  RecipeDef('bamia_tajine', 'طاجن بامية باللحمة الضاني في الفرن', 'Okra & Lamb Tagine from the Oven', <String>['🥩', '🥘', '🔥', '🧄'], 31, 3),
  RecipeDef('seafood_crab_tray', 'صينية سمك مشكل وكابوريا وجمبري', 'Mixed Fish, Crab & Shrimp Tray', <String>['🐟', '🦀', '🧄', '🍋'], 35, 1),
  RecipeDef('macarona_bechamel', 'صينية مكرونة بشاميل باللحمة المفرومة', 'Bechamel Pasta Tray with Minced Beef', <String>['🍝', '🥩', '🥛', '🔥'], 26, 3),
  RecipeDef('white_sauce_beef_pasta', 'مكرونة وايت صوص مع شرائح اللحم', 'White Sauce Pasta with Beef Strips', <String>['🍝', '🥛', '🥩', '🧀'], 32, 3),
  RecipeDef('roqaq_meat_cheese', 'صينية رقاق باللحمة المفرومة والجبنة', 'Roqaq Tray with Minced Beef & Cheese', <String>['🫓', '🧀', '🧈', '🔥'], 29, 3),
  RecipeDef('mahshi_mushakal', 'حلة محشي مشكل (ورق عنب وكوسة وفلفل)', 'Mixed Mahshi Pot (Vine Leaves, Zucchini & Peppers)', <String>['🍚', '🍃', '🫑', '🍲'], 30, 3),
  RecipeDef('molokhia_tasha', 'طاجن ملوخية خضراء بشهقة الطشة', 'Green Molokhia Tagine with a Sizzling Tasha', <String>['🍲', '🌿', '🧄'], 23, 3),
  RecipeDef('fattah_moza', 'فتة مصرية بالموزة الضاني والخل والثوم', 'Egyptian Fattah with Lamb Shank, Vinegar & Garlic', <String>['🥖', '🍚', '🍅', '🍖'], 35, 3),
  RecipeDef('pizza_pepperoni', 'بيتزا ببروني إيطالي بالجبنة الموتزاريلا', 'Italian Pepperoni Pizza with Mozzarella', <String>['🫓', '🧀', '🍕', '🔥'], 34, 3),
  RecipeDef('pizza_meat', 'بيتزا لحم بلدي ومشروم سوبر سوبريم', 'Supreme Country Beef & Mushroom Pizza', <String>['🫓', '🧀', '🥩', '🔥'], 35, 3),
  RecipeDef('pizza_crunchy', 'بيتزا كرانشي دجاج مقرمش وصوص رانش', 'Crunchy Chicken Pizza with Ranch Sauce', <String>['🧀', '🍗', '🔥', '🫗'], 35, 3),
  RecipeDef('fiteer_meshaltet_sada', 'فطير مشلتت فلاحي بالسمنة البلدي والعسل', 'Farmer Meshaltet Fiteer with Country Ghee & Honey', <String>['🫓', '🧈', '🔥', '🍯'], 28, 3),
  RecipeDef('fiteer_pastrami_kiri', 'فطيرة بالسمنة البلدي محشية بسطرمة وكيري', 'Country Ghee Fiteer Stuffed with Pastrami & Kiri', <String>['🧈', '🧀', '🥩', '🔥'], 33, 3),
  RecipeDef('fiteer_pepperoni_shawarma', 'فطيرة شرقي بالسمنة البلدي (شاورما وببروني)', 'Eastern Fiteer with Country Ghee (Shawarma & Pepperoni)', <String>['🫓', '🥙', '🍕', '🔥'], 35, 3),
  RecipeDef('fiteer_sweet_custard_nutella', 'فطير مسكر بالسمنة البلدي (كاسترد ونوتيلا)', 'Sweet Country Ghee Fiteer (Custard & Nutella)', <String>['🧈', '🍮', '🔥', '🍫'], 30, 3),
  RecipeDef('crepe_shawarma', 'كريب شاورما فراخ وموتزاريلا مقرمش', 'Chicken Shawarma & Mozzarella Crepe', <String>['🥞', '🍗', '🧀', '🔥'], 25, 3),
  RecipeDef('crepe_meat', 'كريب لحمة بلدي وفلفل ألوان وشيدر', 'Country Beef, Bell Pepper & Cheddar Crepe', <String>['🥞', '🥩', '🧀', '🔥'], 28, 3),
  RecipeDef('shawarma_souri', 'ساندوتش شاورما سوري بالثومية على الجريل', 'Syrian Shawarma Sandwich with Garlic Sauce', <String>['🫓', '🧄', '🥩', '🔥'], 26, 1),
  RecipeDef('sausage_sandwich', 'ساندوتش سوسيس بالصوصات والفلفل الألوان', 'Sausage Sandwich with Sauces & Bell Peppers', <String>['🥖', '🌭', '🍅', '🧀'], 18, 3),
  RecipeDef('hawawshi_baladi', 'حواوشي بلدي في الفرن باللحمة المتبلة', 'Baladi Hawawshi Baked with Seasoned Beef', <String>['🫓', '🥩', '🧈', '🔥'], 22, 3),
  RecipeDef('kebda_eskandarani', 'ساندوتشات كبدة إسكندراني بالفلفل والليمون', 'Alexandrian Liver Sandwiches with Pepper & Lemon', <String>['🥖', '🍳', '🫗', '🍋'], 20, 3),
  RecipeDef('roz_bel_laban', 'طبق أرز بلبن فرن بالمكسرات والقشطة', 'Baked Rice Pudding with Nuts & Cream', <String>['🍚', '🍨', '🥥', '🥜'], 16, 3),
  RecipeDef('basbousa_eshta', 'بسبوسة بالسمنة البلدي والقشطة الفلاحي', 'Basbousa with Country Ghee & Clotted Cream', <String>['🍯', '🔥', '🫗', '🥛'], 19, 3),
  RecipeDef('kunafa_cream', 'كنافة بالكريمة والقشطة والمكسرات', 'Kunafa with Cream, Clotted Cream & Nuts', <String>['🌾', '🥛', '🔥', '🥜'], 28, 2),
  RecipeDef('goulash_custard', 'جلاش مورق بالكاسترد والسمنة البلدي', 'Flaky Goulash with Custard & Country Ghee', <String>['🫓', '🍮', '🔥', '✨'], 21, 3),
  RecipeDef('molten_cake', 'مولتن كيك شوكولاتة سايحة مع آيس كريم', 'Molten Chocolate Cake with Ice Cream', <String>['🍫', '🔥', '🍨', '🍓'], 25, 3),
  RecipeDef('cheesecake_berry', 'تشيز كيك بالتوت والفراولة الطبيعية', 'Berry & Fresh Strawberry Cheesecake', <String>['🍪', '🍰', '🍓', '🍒'], 27, 3),
  RecipeDef('millefeuille_royal', 'ميلفيه (ملفيه) فرنسي بالباستري كريم', 'French Millefeuille with Pastry Cream', <String>['🥐', '🍮', '🍫', '🥜'], 32, 2),
  RecipeDef('eclair_chocolate', 'إكلير فرنسي بحشوة الكاسترد والشوكولاتة', 'French Éclair with Custard & Chocolate', <String>['🥖', '🍮', '🍫', '✨'], 26, 1),
  RecipeDef('swiss_roll', 'سويسرول بالكريمة والفراولة والشوكولاتة', 'Swiss Roll with Cream, Strawberry & Chocolate', <String>['🍰', '🍓', '🍥', '🍒'], 22, 3),
  RecipeDef('om_ali_tagen', 'طاجن أم علي بالقشطة والمكسرات في الفرن', 'Oven Om Ali Tagine with Cream & Nuts', <String>['🥐', '🥛', '🍨', '🔥'], 20, 3),
  RecipeDef('burger_classic', 'برجر وسط البلد الكلاسيك', 'Downtown Classic Burger', <String>['🍔', '🥩', '🥬'], 22, 1),
  RecipeDef('cola_drink', 'كولا مثلجة بالليمون', 'Iced Cola with Lemon', <String>['🧊', '🥤'], 15, 1),
  RecipeDef('cheeseburger_double', 'دبل تشيز برجر ملكي', 'Royal Double Cheeseburger', <String>['🍔', '🥩', '🧀', '🍅'], 32, 2),
  RecipeDef('ice_cream_cup', 'آيس كريم الشاطئ بالفواكه', 'Beach Fruit Ice Cream Cup', <String>['🍨', '🍓', '🍒'], 20, 1),
  RecipeDef('smoothie_tropical', 'سموثي استوائي بالمانجو والكيوي', 'Tropical Mango & Kiwi Smoothie', <String>['🧊', '🥭', '🍍'], 24, 1),
  RecipeDef('croissant_butter', 'كرواسون فرنسي بالزبدة', 'French Butter Croissant', <String>['🥐', '🧈', '🔥'], 22, 1),
  RecipeDef('macaron_box', 'ماكارون باريس الملون', 'Colorful Paris Macarons', <String>['🧁', '🍨', '✨'], 28, 1),
  RecipeDef('cosmic_burger', 'برجر المجرة الكوني', 'Cosmic Galaxy Burger', <String>['🛸', '🥩', '✨'], 30, 1),
  RecipeDef('galactic_shake', 'ميلك شيك المجرة المضيء', 'Glowing Galaxy Milkshake', <String>['🥛', '🫐', '⭐'], 28, 1),
  RecipeDef('meteor_fries', 'بطاطس النيازك الحارة', 'Spicy Meteor Fries', <String>['🔪', '🍟', '🌶️'], 26, 1),
  RecipeDef('star_pizza', 'بيتزا الكواكب السبعة', 'Seven Planets Pizza', <String>['🫓', '🪐', '🔥'], 35, 1),
];

const List<String> kAllEmojis = <String>[
  '🫘', '🫗', '🧈', '🍋', '🥬', '🌾', '🔥', '🍅', '🔪', '🍟', '🧀', '🥚', '🌿', '💧', '🥄', '☕', '🍬', '🫖', '🥛', '🥣', '🥥', '🥜', '🧊', '🌺', '🥭', '🍚', '🍝', '🌶️', '🟡', '🧅', '🕊️', '🍢', '🥗', '🥩', '🥘', '🧄', '🐟', '🦀', '🫓', '🍃', '🫑', '🍲', '🥖', '🍖', '🍕', '🍗', '🍯', '🥙', '🍮', '🍫', '🥞', '🌭', '🍳', '🍨', '✨', '🍓', '🍪', '🍰', '🍒', '🥐', '🍥', '🍔', '🥤', '🍍', '🧁', '🛸', '🫐', '⭐', '🪐'
];
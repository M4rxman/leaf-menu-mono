-- Trintaetres lunch menu (Menu Almoço) for the crash test: venue `trintaetres`, QR /q/s6tmfm. Prices in cents, EUR.
-- Re-runnable: deleting the restaurant cascades to everything below. Ids 2 / 101+ stay clear of the demo seed.
-- Subcategories are flattened (the guest menu does not render parent_id yet): Tapiocas -> salgadas / doces.
DELETE FROM restaurants WHERE slug IN ('trintaetres', 'almoco') OR id = 2;

INSERT INTO restaurants (id, slug, qr_code, default_lang) VALUES (2, 'trintaetres', 's6tmfm', 'pt');

INSERT INTO restaurant_langs (restaurant_id, lang, position) VALUES (2, 'pt', 10), (2, 'en', 20);

INSERT INTO restaurant_i18n (restaurant_id, lang, name, about) VALUES
  (2, 'pt', 'Trintaetres', 'Menu Almoço'),
  (2, 'en', 'Trintaetres', 'Lunch Menu');

INSERT INTO categories (id, restaurant_id, position) VALUES
  (101, 2, 10), (102, 2, 20), (103, 2, 30), (104, 2, 40);

INSERT INTO category_i18n (category_id, lang, name) VALUES
  (101, 'pt', 'Açaí'), (101, 'en', 'Açaí'),
  (102, 'pt', 'Tapiocas salgadas'), (102, 'en', 'Savoury tapiocas'),
  (103, 'pt', 'Tapiocas doces'), (103, 'en', 'Sweet tapiocas'),
  (104, 'pt', 'Bebidas'), (104, 'en', 'Drinks');

INSERT INTO dishes (id, restaurant_id, category_id, position, price_cents) VALUES
  (101, 2, 101, 10, 900),
  (102, 2, 102, 10, 600),
  (103, 2, 102, 20, 600),
  (104, 2, 102, 30, 650),
  (105, 2, 102, 40, 690),
  (106, 2, 102, 50, 750),
  (107, 2, 102, 60, 690),
  (108, 2, 103, 10, 600),
  (109, 2, 103, 20, 600),
  (110, 2, 103, 30, 650),
  (111, 2, 103, 40, 690),
  (112, 2, 103, 50, 690),
  (113, 2, 103, 60, 750),
  (114, 2, 103, 70, 750),
  (115, 2, 104, 10, 350),
  (116, 2, 104, 20, 250),
  (117, 2, 104, 30, 370),
  (118, 2, 104, 40, 400),
  (119, 2, 104, 50, 350),
  (120, 2, 104, 60, 200),
  (121, 2, 104, 70, 300),
  (122, 2, 104, 80, 400);

INSERT INTO dish_i18n (dish_id, lang, name, description) VALUES
  (101, 'pt', 'Açaí Bowl', 'Açaí, iogurte grego, granola, mel, morango e banana'),
  (101, 'en', 'Açaí bowl', 'Açaí, Greek yogurt, granola, honey, strawberry and banana'),
  (102, 'pt', 'Queijo e Tomate', 'Queijo mozzarella, tomate e orégãos'),
  (102, 'en', 'Cheese and tomato', 'Mozzarella cheese, tomato and oregano'),
  (103, 'pt', 'Queijo', 'Queijo mozzarella e orégãos'),
  (103, 'en', 'Cheese', 'Mozzarella cheese and oregano'),
  (104, 'pt', 'Ovo', 'Queijo mozzarella, tomate, ovo estrelado e orégãos'),
  (104, 'en', 'Egg', 'Mozzarella cheese, tomato, fried egg and oregano'),
  (105, 'pt', 'Fiambre', 'Queijo mozzarella, fiambre de peru e orégãos'),
  (105, 'en', 'Ham', 'Mozzarella cheese, turkey ham and oregano'),
  (106, 'pt', 'Atum', 'Queijo mozzarella, tomate, atum e orégãos'),
  (106, 'en', 'Tuna', 'Mozzarella cheese, tomato, tuna and oregano'),
  (107, 'pt', 'Hummus', 'Queijo mozzarella, tomate, hummus, pepino e orégãos'),
  (107, 'en', 'Hummus', 'Mozzarella cheese, tomato, hummus, cucumber and oregano'),
  (108, 'pt', 'Compota', NULL), (108, 'en', 'Jam', NULL),
  (109, 'pt', 'Banana, Canela e Mel', NULL), (109, 'en', 'Banana, cinnamon and honey', NULL),
  (110, 'pt', 'Doce de Leite', NULL), (110, 'en', 'Dulce de leche', NULL),
  (111, 'pt', 'Leite Condensado e Coco', NULL), (111, 'en', 'Condensed milk and coconut', NULL),
  (112, 'pt', 'Manteiga de Amendoim', NULL), (112, 'en', 'Peanut butter', NULL),
  (113, 'pt', 'Chocolate e Coco', NULL), (113, 'en', 'Chocolate and coconut', NULL),
  (114, 'pt', 'Goiabada e Queijo', NULL), (114, 'en', 'Guava paste and cheese', NULL),
  (115, 'pt', 'Soda', NULL), (115, 'en', 'Soda', NULL),
  (116, 'pt', 'Limonada', NULL), (116, 'en', 'Lemonade', NULL),
  (117, 'pt', 'Sumo de Laranja', NULL), (117, 'en', 'Orange juice', NULL),
  (118, 'pt', 'Sumo de Abacaxi', NULL), (118, 'en', 'Pineapple juice', NULL),
  (119, 'pt', 'Copo de Vinho', NULL), (119, 'en', 'Glass of wine', NULL),
  (120, 'pt', 'Cerveja 20 cl', NULL), (120, 'en', 'Beer 20 cl', NULL),
  (121, 'pt', 'Cerveja 33 cl', NULL), (121, 'en', 'Beer 33 cl', NULL),
  (122, 'pt', 'Cerveja 50 cl', NULL), (122, 'en', 'Beer 50 cl', NULL);

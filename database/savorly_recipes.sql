-- Run in savorly AFTER savorly_products.sql. PostgreSQL.
BEGIN;
CREATE TABLE IF NOT EXISTS recipes (
 id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 name VARCHAR(150) NOT NULL UNIQUE,
 category VARCHAR(50) NOT NULL,
 description TEXT NOT NULL,
 instructions TEXT NOT NULL,
 cooking_time INTEGER NOT NULL CHECK (cooking_time > 0),
 servings INTEGER NOT NULL DEFAULT 1 CHECK (servings > 0),
 taste VARCHAR(30) NOT NULL
);
CREATE TABLE IF NOT EXISTS recipe_ingredients (
 recipe_id INTEGER NOT NULL REFERENCES recipes(id) ON DELETE CASCADE,
 product_id INTEGER NOT NULL REFERENCES products(id),
 quantity_grams NUMERIC(8,2) NOT NULL CHECK (quantity_grams > 0),
 is_optional BOOLEAN NOT NULL DEFAULT FALSE,
 PRIMARY KEY (recipe_id, product_id)
);
CREATE INDEX IF NOT EXISTS recipe_ingredients_product_idx ON recipe_ingredients(product_id);

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Омлет зі шпинатом', 'Сніданок', 'Страва з таких продуктів: куряче яйце, шпинат, молоко 2,5%, вершкове масло.', 'Збий яйця з молоком. Припусти шпинат на маслі, залий яйцями та готуй до повного схоплення.', 12, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Омлет зі шпинатом'), (SELECT id FROM products WHERE name = 'Куряче яйце'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Омлет зі шпинатом'), (SELECT id FROM products WHERE name = 'Шпинат'), 50) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Омлет зі шпинатом'), (SELECT id FROM products WHERE name = 'Молоко 2,5%'), 30) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Омлет зі шпинатом'), (SELECT id FROM products WHERE name = 'Вершкове масло'), 5) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Вівсянка з бананом', 'Сніданок', 'Страва з таких продуктів: вівсяні пластівці сухі, молоко 2,5%, банан.', 'Вари пластівці в молоці до м’якості. Додай нарізаний банан.', 10, 1, 'Солодкий') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Вівсянка з бананом'), (SELECT id FROM products WHERE name = 'Вівсяні пластівці сухі'), 60) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Вівсянка з бананом'), (SELECT id FROM products WHERE name = 'Молоко 2,5%'), 200) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Вівсянка з бананом'), (SELECT id FROM products WHERE name = 'Банан'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Сирники', 'Сніданок', 'Страва з таких продуктів: кисломолочний сир 5%, куряче яйце, борошно пшеничне, соняшникова олія.', 'Змішай сир, яйце та борошно. Сформуй сирники й обсмаж на олії до готовності.', 25, 1, 'Солодкий') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Сирники'), (SELECT id FROM products WHERE name = 'Кисломолочний сир 5%'), 200) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Сирники'), (SELECT id FROM products WHERE name = 'Куряче яйце'), 50) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Сирники'), (SELECT id FROM products WHERE name = 'Борошно пшеничне'), 30) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Сирники'), (SELECT id FROM products WHERE name = 'Соняшникова олія'), 5) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Тост з авокадо та яйцем', 'Сніданок', 'Страва з таких продуктів: хліб пшеничний, авокадо, куряче яйце.', 'Підсуши хліб. Розімни авокадо, виклади на тост і додай повністю зварене яйце.', 15, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Тост з авокадо та яйцем'), (SELECT id FROM products WHERE name = 'Хліб пшеничний'), 60) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Тост з авокадо та яйцем'), (SELECT id FROM products WHERE name = 'Авокадо'), 80) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Тост з авокадо та яйцем'), (SELECT id FROM products WHERE name = 'Куряче яйце'), 50) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Млинці з бананом', 'Сніданок', 'Страва з таких продуктів: борошно пшеничне, молоко 2,5%, куряче яйце, банан, соняшникова олія.', 'Збий борошно, молоко та яйце. Посмаж тонкі млинці на олії, загорни в них банан.', 25, 1, 'Солодкий') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Млинці з бананом'), (SELECT id FROM products WHERE name = 'Борошно пшеничне'), 70) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Млинці з бананом'), (SELECT id FROM products WHERE name = 'Молоко 2,5%'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Млинці з бананом'), (SELECT id FROM products WHERE name = 'Куряче яйце'), 50) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Млинці з бананом'), (SELECT id FROM products WHERE name = 'Банан'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Млинці з бананом'), (SELECT id FROM products WHERE name = 'Соняшникова олія'), 5) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Йогурт з полуницею та мигдалем', 'Десерт', 'Страва з таких продуктів: йогурт натуральний, полуниця, мигдаль.', 'Помий полуницю, наріж і змішай з йогуртом та подрібненим мигдалем.', 5, 1, 'Солодкий') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Йогурт з полуницею та мигдалем'), (SELECT id FROM products WHERE name = 'Йогурт натуральний'), 200) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Йогурт з полуницею та мигдалем'), (SELECT id FROM products WHERE name = 'Полуниця'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Йогурт з полуницею та мигдалем'), (SELECT id FROM products WHERE name = 'Мигдаль'), 20) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Курка з рисом', 'Основна страва', 'Страва з таких продуктів: куряче філе, рис білий сухий, морква, цибуля ріпчаста, соняшникова олія.', 'Відвари рис у воді. Обсмаж цибулю, моркву та нарізану курку до внутрішньої температури 74°C. Змішай з рисом.', 35, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Курка з рисом'), (SELECT id FROM products WHERE name = 'Куряче філе'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Курка з рисом'), (SELECT id FROM products WHERE name = 'Рис білий сухий'), 70) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Курка з рисом'), (SELECT id FROM products WHERE name = 'Морква'), 60) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Курка з рисом'), (SELECT id FROM products WHERE name = 'Цибуля ріпчаста'), 40) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Курка з рисом'), (SELECT id FROM products WHERE name = 'Соняшникова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Гречка з індичкою', 'Основна страва', 'Страва з таких продуктів: філе індички, гречка суха, цибуля ріпчаста, соняшникова олія.', 'Відвари гречку. Обсмаж цибулю та індичку до 74°C, змішай з гречкою.', 30, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Гречка з індичкою'), (SELECT id FROM products WHERE name = 'Філе індички'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Гречка з індичкою'), (SELECT id FROM products WHERE name = 'Гречка суха'), 70) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Гречка з індичкою'), (SELECT id FROM products WHERE name = 'Цибуля ріпчаста'), 40) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Гречка з індичкою'), (SELECT id FROM products WHERE name = 'Соняшникова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Макарони з яловичиною', 'Основна страва', 'Страва з таких продуктів: макарони сухі, яловичий фарш 10% жиру, помідор, цибуля ріпчаста, оливкова олія.', 'Відвари макарони. Обсмаж цибулю і фарш до 71°C, додай помідори та протушкуй. Змішай.', 30, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Макарони з яловичиною'), (SELECT id FROM products WHERE name = 'Макарони сухі'), 90) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Макарони з яловичиною'), (SELECT id FROM products WHERE name = 'Яловичий фарш 10% жиру'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Макарони з яловичиною'), (SELECT id FROM products WHERE name = 'Помідор'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Макарони з яловичиною'), (SELECT id FROM products WHERE name = 'Цибуля ріпчаста'), 40) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Макарони з яловичиною'), (SELECT id FROM products WHERE name = 'Оливкова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Лосось з броколі', 'Основна страва', 'Страва з таких продуктів: лосось, броколі, оливкова олія, лимон.', 'Запікай лосось і броколі з олією при 190°C до готовності риби (63°C). Додай лимон.', 25, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Лосось з броколі'), (SELECT id FROM products WHERE name = 'Лосось'), 160) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Лосось з броколі'), (SELECT id FROM products WHERE name = 'Броколі'), 200) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Лосось з броколі'), (SELECT id FROM products WHERE name = 'Оливкова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Лосось з броколі'), (SELECT id FROM products WHERE name = 'Лимон'), 20) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Тріска з картоплею', 'Основна страва', 'Страва з таких продуктів: тріска, картопля, оливкова олія.', 'Наріж картоплю та запікай з олією при 200°C 20 хвилин. Додай тріску і готуй до 63°C та м’якості картоплі.', 40, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Тріска з картоплею'), (SELECT id FROM products WHERE name = 'Тріска'), 180) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Тріска з картоплею'), (SELECT id FROM products WHERE name = 'Картопля'), 250) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Тріска з картоплею'), (SELECT id FROM products WHERE name = 'Оливкова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Креветки з макаронами', 'Основна страва', 'Страва з таких продуктів: креветки, макарони сухі, помідор, оливкова олія.', 'Відвари макарони. Обсмаж очищені креветки до непрозорості та готовності, додай помідори й макарони.', 25, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Креветки з макаронами'), (SELECT id FROM products WHERE name = 'Креветки'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Креветки з макаронами'), (SELECT id FROM products WHERE name = 'Макарони сухі'), 90) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Креветки з макаронами'), (SELECT id FROM products WHERE name = 'Помідор'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Креветки з макаронами'), (SELECT id FROM products WHERE name = 'Оливкова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Свиняча вирізка з овочами', 'Основна страва', 'Страва з таких продуктів: свиняча вирізка, кабачок, перець солодкий, соняшникова олія.', 'Обсмаж овочі та вирізку до 63°C усередині м’яса, дай м’ясу відпочити 3 хвилини.', 35, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Свиняча вирізка з овочами'), (SELECT id FROM products WHERE name = 'Свиняча вирізка'), 160) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Свиняча вирізка з овочами'), (SELECT id FROM products WHERE name = 'Кабачок'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Свиняча вирізка з овочами'), (SELECT id FROM products WHERE name = 'Перець солодкий'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Свиняча вирізка з овочами'), (SELECT id FROM products WHERE name = 'Соняшникова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Куряче стегно з картоплею', 'Основна страва', 'Страва з таких продуктів: куряче стегно без шкіри, картопля, цибуля ріпчаста, соняшникова олія.', 'Наріж картоплю та цибулю, додай олію і курку. Запікай при 200°C до м’якості картоплі та 74°C усередині курки.', 45, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Куряче стегно з картоплею'), (SELECT id FROM products WHERE name = 'Куряче стегно без шкіри'), 180) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Куряче стегно з картоплею'), (SELECT id FROM products WHERE name = 'Картопля'), 250) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Куряче стегно з картоплею'), (SELECT id FROM products WHERE name = 'Цибуля ріпчаста'), 50) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Куряче стегно з картоплею'), (SELECT id FROM products WHERE name = 'Соняшникова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Рис з овочами та яйцем', 'Основна страва', 'Страва з таких продуктів: рис білий сухий, куряче яйце, горох зелений, морква, соняшникова олія.', 'Відвари рис. Обсмаж овочі, додай яйця і готуй до схоплення, потім перемішай з рисом.', 25, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Рис з овочами та яйцем'), (SELECT id FROM products WHERE name = 'Рис білий сухий'), 70) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Рис з овочами та яйцем'), (SELECT id FROM products WHERE name = 'Куряче яйце'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Рис з овочами та яйцем'), (SELECT id FROM products WHERE name = 'Горох зелений'), 70) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Рис з овочами та яйцем'), (SELECT id FROM products WHERE name = 'Морква'), 50) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Рис з овочами та яйцем'), (SELECT id FROM products WHERE name = 'Соняшникова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Макарони з сиром', 'Основна страва', 'Страва з таких продуктів: макарони сухі, сир чедер, молоко 2,5%, вершкове масло, борошно пшеничне.', 'Відвари макарони. Прогрій масло з борошном, поступово додай молоко і сир. Змішай соус з макаронами.', 20, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Макарони з сиром'), (SELECT id FROM products WHERE name = 'Макарони сухі'), 90) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Макарони з сиром'), (SELECT id FROM products WHERE name = 'Сир чедер'), 50) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Макарони з сиром'), (SELECT id FROM products WHERE name = 'Молоко 2,5%'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Макарони з сиром'), (SELECT id FROM products WHERE name = 'Вершкове масло'), 5) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Макарони з сиром'), (SELECT id FROM products WHERE name = 'Борошно пшеничне'), 5) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Овочеве рагу', 'Основна страва', 'Страва з таких продуктів: кабачок, баклажан, помідор, цибуля ріпчаста, оливкова олія.', 'Наріж овочі. Обсмаж цибулю, додай решту овочів і тушкуй до м’якості.', 35, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Овочеве рагу'), (SELECT id FROM products WHERE name = 'Кабачок'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Овочеве рагу'), (SELECT id FROM products WHERE name = 'Баклажан'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Овочеве рагу'), (SELECT id FROM products WHERE name = 'Помідор'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Овочеве рагу'), (SELECT id FROM products WHERE name = 'Цибуля ріпчаста'), 50) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Овочеве рагу'), (SELECT id FROM products WHERE name = 'Оливкова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Гречка з печерицями', 'Основна страва', 'Страва з таких продуктів: гречка суха, печериці, цибуля ріпчаста, соняшникова олія.', 'Відвари гречку. Обсмаж цибулю і гриби до готовності, змішай.', 25, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Гречка з печерицями'), (SELECT id FROM products WHERE name = 'Гречка суха'), 80) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Гречка з печерицями'), (SELECT id FROM products WHERE name = 'Печериці'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Гречка з печерицями'), (SELECT id FROM products WHERE name = 'Цибуля ріпчаста'), 50) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Гречка з печерицями'), (SELECT id FROM products WHERE name = 'Соняшникова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Салат з помідорів та моцарели', 'Салат', 'Страва з таких продуктів: помідор, моцарела, оливкова олія.', 'Наріж помідори та моцарелу, полий олією.', 10, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з помідорів та моцарели'), (SELECT id FROM products WHERE name = 'Помідор'), 200) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з помідорів та моцарели'), (SELECT id FROM products WHERE name = 'Моцарела'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з помідорів та моцарели'), (SELECT id FROM products WHERE name = 'Оливкова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Салат з огірка та авокадо', 'Салат', 'Страва з таких продуктів: огірок, авокадо, лимон, оливкова олія.', 'Наріж огірок та авокадо, заправ лимонним соком і олією.', 10, 1, 'Кислий') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з огірка та авокадо'), (SELECT id FROM products WHERE name = 'Огірок'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з огірка та авокадо'), (SELECT id FROM products WHERE name = 'Авокадо'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з огірка та авокадо'), (SELECT id FROM products WHERE name = 'Лимон'), 15) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з огірка та авокадо'), (SELECT id FROM products WHERE name = 'Оливкова олія'), 5) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Салат з нутом', 'Салат', 'Страва з таких продуктів: нут варений, помідор, огірок, лимон, оливкова олія.', 'Змішай готовий варений нут з нарізаними овочами, заправ соком лимона й олією.', 10, 1, 'Кислий') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з нутом'), (SELECT id FROM products WHERE name = 'Нут варений'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з нутом'), (SELECT id FROM products WHERE name = 'Помідор'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з нутом'), (SELECT id FROM products WHERE name = 'Огірок'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з нутом'), (SELECT id FROM products WHERE name = 'Лимон'), 15) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з нутом'), (SELECT id FROM products WHERE name = 'Оливкова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Салат з буряком та горіхами', 'Салат', 'Страва з таких продуктів: буряк, волоський горіх, сметана 20%.', 'Відвари буряк до м’якості, охолоди, натри та змішай з горіхами і сметаною.', 50, 1, 'Солодкий') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з буряком та горіхами'), (SELECT id FROM products WHERE name = 'Буряк'), 200) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з буряком та горіхами'), (SELECT id FROM products WHERE name = 'Волоський горіх'), 25) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з буряком та горіхами'), (SELECT id FROM products WHERE name = 'Сметана 20%'), 30) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Капустяний салат', 'Салат', 'Страва з таких продуктів: капуста білокачанна, морква, лимон, соняшникова олія.', 'Нашаткуй капусту, натри моркву, змішай з лимонним соком та олією.', 10, 1, 'Кислий') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Капустяний салат'), (SELECT id FROM products WHERE name = 'Капуста білокачанна'), 200) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Капустяний салат'), (SELECT id FROM products WHERE name = 'Морква'), 70) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Капустяний салат'), (SELECT id FROM products WHERE name = 'Лимон'), 15) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Капустяний салат'), (SELECT id FROM products WHERE name = 'Соняшникова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Салат з тунцем', 'Салат', 'Страва з таких продуктів: тунець свіжий, огірок, помідор, лимон, оливкова олія.', 'Приготуй тунець до 63°C, охолоди та наріж. Змішай з овочами, лимонним соком і олією.', 20, 1, 'Кислий') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з тунцем'), (SELECT id FROM products WHERE name = 'Тунець свіжий'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з тунцем'), (SELECT id FROM products WHERE name = 'Огірок'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з тунцем'), (SELECT id FROM products WHERE name = 'Помідор'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з тунцем'), (SELECT id FROM products WHERE name = 'Лимон'), 15) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Салат з тунцем'), (SELECT id FROM products WHERE name = 'Оливкова олія'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Картопляний суп', 'Суп', 'Страва з таких продуктів: картопля, морква, цибуля ріпчаста, вершкове масло.', 'Наріж овочі, припусти цибулю на маслі. Додай воду та овочі, вари до м’якості.', 35, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Картопляний суп'), (SELECT id FROM products WHERE name = 'Картопля'), 200) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Картопляний суп'), (SELECT id FROM products WHERE name = 'Морква'), 70) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Картопляний суп'), (SELECT id FROM products WHERE name = 'Цибуля ріпчаста'), 50) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Картопляний суп'), (SELECT id FROM products WHERE name = 'Вершкове масло'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Крем-суп з броколі', 'Суп', 'Страва з таких продуктів: броколі, картопля, молоко 2,5%, вершкове масло.', 'Відвари броколі та картоплю у воді, подрібни блендером. Додай молоко та масло, прогрій.', 30, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Крем-суп з броколі'), (SELECT id FROM products WHERE name = 'Броколі'), 250) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Крем-суп з броколі'), (SELECT id FROM products WHERE name = 'Картопля'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Крем-суп з броколі'), (SELECT id FROM products WHERE name = 'Молоко 2,5%'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Крем-суп з броколі'), (SELECT id FROM products WHERE name = 'Вершкове масло'), 10) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Курячий суп з рисом', 'Суп', 'Страва з таких продуктів: куряче філе, рис білий сухий, морква, цибуля ріпчаста.', 'Вари нарізану курку у воді, додай рис та овочі. Готуй до м’якості рису та 74°C усередині курки.', 40, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Курячий суп з рисом'), (SELECT id FROM products WHERE name = 'Куряче філе'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Курячий суп з рисом'), (SELECT id FROM products WHERE name = 'Рис білий сухий'), 40) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Курячий суп з рисом'), (SELECT id FROM products WHERE name = 'Морква'), 60) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Курячий суп з рисом'), (SELECT id FROM products WHERE name = 'Цибуля ріпчаста'), 40) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Суп з квасолею', 'Суп', 'Страва з таких продуктів: квасоля варена, помідор, морква, цибуля ріпчаста, соняшникова олія.', 'Припусти цибулю й моркву на олії, додай воду, помідори та варену квасолю. Вари до м’якості овочів.', 30, 1, 'Солоний') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Суп з квасолею'), (SELECT id FROM products WHERE name = 'Квасоля варена'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Суп з квасолею'), (SELECT id FROM products WHERE name = 'Помідор'), 150) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Суп з квасолею'), (SELECT id FROM products WHERE name = 'Морква'), 60) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Суп з квасолею'), (SELECT id FROM products WHERE name = 'Цибуля ріпчаста'), 50) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Суп з квасолею'), (SELECT id FROM products WHERE name = 'Соняшникова олія'), 5) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Запечене яблуко з горіхами', 'Десерт', 'Страва з таких продуктів: яблуко, волоський горіх.', 'Видали серцевину яблука, наповни горіхами та запікай при 180°C до м’якості.', 25, 1, 'Солодкий') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Запечене яблуко з горіхами'), (SELECT id FROM products WHERE name = 'Яблуко'), 180) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Запечене яблуко з горіхами'), (SELECT id FROM products WHERE name = 'Волоський горіх'), 20) ON CONFLICT (recipe_id, product_id) DO NOTHING;

INSERT INTO recipes (name, category, description, instructions, cooking_time, servings, taste) VALUES ('Бананово-полуничний смузі', 'Десерт', 'Страва з таких продуктів: банан, полуниця, кефір 2,5%.', 'Збий банан, полуницю та кефір у блендері до однорідності.', 5, 1, 'Солодкий') ON CONFLICT (name) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Бананово-полуничний смузі'), (SELECT id FROM products WHERE name = 'Банан'), 120) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Бананово-полуничний смузі'), (SELECT id FROM products WHERE name = 'Полуниця'), 100) ON CONFLICT (recipe_id, product_id) DO NOTHING;
INSERT INTO recipe_ingredients (recipe_id, product_id, quantity_grams) VALUES ((SELECT id FROM recipes WHERE name = 'Бананово-полуничний смузі'), (SELECT id FROM products WHERE name = 'Кефір 2,5%'), 200) ON CONFLICT (recipe_id, product_id) DO NOTHING;

CREATE OR REPLACE VIEW recipe_nutrition AS
SELECT r.id AS recipe_id, r.name,
 ROUND(SUM(p.calories * ri.quantity_grams / 100), 2) AS calories,
 ROUND(SUM(p.protein * ri.quantity_grams / 100), 2) AS protein,
 ROUND(SUM(p.fat * ri.quantity_grams / 100), 2) AS fat,
 ROUND(SUM(p.carbs * ri.quantity_grams / 100), 2) AS carbs
FROM recipes r JOIN recipe_ingredients ri ON ri.recipe_id = r.id
JOIN products p ON p.id = ri.product_id
GROUP BY r.id, r.name;
COMMIT;

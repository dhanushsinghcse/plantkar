CREATE DATABASE IF NOT EXISTS plantkar CHARACTER SET utf8mb4;
USE plantkar;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  phone VARCHAR(20) DEFAULT '',
  password VARCHAR(255) NOT NULL,
  user_type VARCHAR(40) DEFAULT 'Local Farmer',
  location VARCHAR(120) DEFAULT '',
  api_token VARCHAR(64) DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS crops (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(80) NOT NULL,
  description TEXT,
  soils VARCHAR(120),
  months VARCHAR(120),
  weathers VARCHAR(60),
  water VARCHAR(80),
  profit_level VARCHAR(20),
  tips TEXT
);

CREATE TABLE IF NOT EXISTS search_history (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  soil VARCHAR(30), month VARCHAR(10), weather VARCHAR(20), water VARCHAR(30),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO crops (name,description,soils,months,weathers,water,profit_level,tips) VALUES
('Tomato','Popular vegetable with steady market demand all year.','Loamy,Red,Sandy','Oct,Nov,Dec,Jan,Feb','Normal','Once a day','High','Use stakes for support and mulch to keep soil moist.'),
('Rice','Staple crop that loves standing water and warm wet weather.','Clay,Silt,Black','Jun,Jul,Aug','Humid,Dense','Twice a day','Medium','Keep 2-5 cm of water in the field during early growth.'),
('Wheat','Winter cereal crop, good for large and small fields.','Loamy,Clay','Nov,Dec,Jan','Normal','Every 2 days','Medium','Sow in rows and irrigate at crown-root stage.'),
('Cotton','Cash crop that grows well in black soil.','Black','Jun,Jul,Aug','Normal,Humid','Once a day','High','Needs good drainage; avoid waterlogging.'),
('Groundnut','Peanut - good oil crop that also enriches the soil.','Sandy,Red,Loamy','Jun,Jul,Oct,Nov','Normal','Every 2 days','Medium','Light, well-drained soil gives best pod formation.'),
('Chilli','High value spice crop with strong local demand.','Loamy,Red,Black','Jun,Jul,Oct,Nov','Normal,Humid','Once a day','High','Remove weeds early and avoid over-watering.'),
('Banana','Year-round fruit crop with high returns.','Loamy,Clay,Silt','All','Humid,Dense','Twice a day','High','Protect from strong wind and give plenty of organic manure.'),
('Turmeric','Spice crop with good export and local price.','Loamy,Red,Clay','Apr,May,Jun','Humid,Dense','Once a day','High','Mulch with dry leaves after planting.'),
('Okra (Lady finger)','Quick growing vegetable, harvest in about 50 days.','Loamy,Sandy','Feb,Mar,Jun,Jul','Normal,Humid','Once a day','Medium','Pick pods every 2 days for continuous yield.'),
('Cumin','Dry-climate spice, very profitable in Gujarat.','Sandy,Loamy','Nov,Dec','Normal','Every 2 days','High','Avoid cloudy, humid weather - it causes blight.'),
('Coriander','Fast leafy herb, great for home gardens and markets.','Loamy,Sandy','Oct,Nov,Dec,Jan,Feb','Normal','Once a day','Medium','Sow seeds thickly and harvest leaves in 30-40 days.'),
('Aloe Vera','Low-maintenance plant with growing cosmetic demand.','Sandy,Red','All','Normal','Every 2 days','Medium','Never let water stand around the roots.'),
('Sugarcane','Long duration crop with big returns for large land.','Loamy,Clay,Black','Feb,Mar,Oct','Humid,Dense','Twice a day','High','Plant disease-free setts and earth up after 3 months.'),
('Marigold','Flower crop sold for festivals and decoration.','Loamy,Red,Sandy','Jun,Jul,Sep,Oct','Normal,Humid','Once a day','Medium','Pinch tips after 30 days for more flowers.');

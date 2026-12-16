-- 1. Crear y seleccionar la base de datos
CREATE DATABASE  comida_rapida_db;
USE comida_rapida_db;

-- 2. Crear la tabla
CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    caracteristicas TEXT NOT NULL,
    imagen_url VARCHAR(255) NOT NULL
);

INSERT INTO productos (nombre, precio, caracteristicas, imagen_url) VALUES
('Hamburguesa Doble Tocino', 11.50, 'Doble carne de res, doble queso cheddar, tiras de tocino crocante, cebolla caramelizada y salsa BBQ.', 'https://ejemplo.com/hamburguesa_doble.jpg'),
('Hamburguesa de Pollo Crispy', 9.25, 'Pechuga de pollo empanizada crujiente, lechuga fresca, tomate, pepinillos y mayonesa de ajo.', 'https://ejemplo.com/hamburguesa_pollo.jpg'),
('Pizza Hawaiana', 13.50, 'Masa artesanal, salsa de tomate, queso mozzarella, trozos de jamón ahumado y piña dulce.', 'https://ejemplo.com/pizza_hawaiana.jpg'),
('Pizza Cuatro Quesos', 14.20, 'Combinación de quesos mozzarella, parmesano, gorgonzola y provolone sobre masa crujiente.', 'https://ejemplo.com/pizza_quesos.jpg'),
('Alitas Picantes (10 unidades)', 10.75, 'Alitas de pollo bañadas en salsa buffalo picante, servidas con bastones de apio y aderezo blue cheese.', 'https://ejemplo.com/alitas_picantes.jpg'),
('Tacos de Carne Asada (3 unidades)', 8.90, 'Tortillas de maíz con carne de res asada al carbón, cilantro, cebolla picada, limón y guacamole.', 'https://ejemplo.com/tacos_carne.jpg'),
('Burrito Supremo', 9.80, 'Tortilla de harina gigante rellena de carne molida sazonada, frijoles refritos, arroz, queso, crema agria y pico de gallo.', 'https://ejemplo.com/burrito_supremo.jpg'),
('Quesadilla de Pollo', 7.95, 'Tortilla de harina dorada a la plancha rellena de pollo desmechado, queso fundido y salsa roja.', 'https://ejemplo.com/quesadilla_pollo.jpg'),
('Nachos con Carne y Queso', 8.40, 'Totopos de maíz crujientes cubiertos con queso cheddar caliente, carne molida, jalapeños y guacamole.', 'https://ejemplo.com/nachos_supremos.jpg'),
('Nuggets de Pollo (12 unidades)', 6.90, 'Trozos de pechuga de pollo empanizados y dorados, acompañados de salsa miel mostaza o BBQ.', 'https://ejemplo.com/nuggets_pollo.jpg'),
('Sándwich Club', 9.50, 'Tres pisos de pan tostado con pechuga de pavo, tocino, queso suizo, lechuga, tomate y mayonesa.', 'https://ejemplo.com/sandwich_club.jpg'),
('Sándwich Philly Cheesesteak', 10.90, 'Pan baguette suave relleno de láminas de carne de res salteada con cebolla, pimientos y queso provolone derretido.', 'https://ejemplo.com/philly_cheesesteak.jpg'),
('Salchipapas Especiales', 7.50, 'Cama de papas fritas crocantes con rodajas de salchicha dorada, queso rallado, salsa rosada y tártara.', 'https://ejemplo.com/salchipapas.jpg'),
('Aros de Cebolla', 4.95, 'Aros de cebolla dulce rebozados y fritos hasta quedar dorados, servidos con salsa ranch.', 'https://ejemplo.com/aros_cebolla.jpg'),
('Dedos de Mozzarella (6 unidades)', 6.20, 'Bastones de queso mozzarella empanizados con hierbas italianas, acompañados de salsa marinara.', 'https://ejemplo.com/dedos_mozzarella.jpg'),
('Wrap César con Pollo', 8.10, 'Tortilla de trigo rellena de tiras de pollo a la parrilla, lechuga romana, queso parmesano y aderezo César.', 'https://ejemplo.com/wrap_cesar.jpg'),
('Costillas BBQ (Media porción)', 15.50, 'Costillas de cerdo horneadas a fuego lento glaseadas con salsa barbacoa dulce, acompañadas de papas fritas.', 'https://ejemplo.com/costillas_bbq.jpg'),
('Arepa Rellena Mixta', 6.80, 'Arepa de maíz asada rellena de carne desmechada, pollo, queso amarillo rallado y salsa de ajo.', 'https://ejemplo.com/arepa_mixta.jpg'),
('Empanadas de Carne (4 unidades)', 5.50, 'Empanadas crujientes de maíz rellenas de carne guisada con papa, servidas con ají casero.', 'https://ejemplo.com/empanadas.jpg'),
('Malteada de Chocolate', 4.75, 'Bebida cremosa batida con helado de chocolate, leche entera, crema batida y sirope de cacao.', 'https://ejemplo.com/malteada_chocolate.jpg');
-- 4. Consultar los datos
SELECT * FROM productos;
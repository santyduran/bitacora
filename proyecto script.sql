#Drop Database turism
CREATE DATABASE turism
use turism
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    edad INT,
    fecha_nacimiento DATE,
    telefono VARCHAR(20) not null,
    fecha_modificacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ciudades (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    departamento VARCHAR(100),
    pais VARCHAR(100) NOT NULL DEFAULT 'Colombia'
);

CREATE TABLE hoteles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    ciudad_id INT NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100),
    sitio_web VARCHAR(255),
    estrellas TINYINT CHECK (estrellas >= 1 AND estrellas <= 5),
    descripcion TEXT,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY (ciudad_id) REFERENCES ciudades(id)
);	


CREATE TABLE restaurantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    ciudad_id INT NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100),
    sitio_web VARCHAR(255),
    tipo_cocina VARCHAR(100),
    horario_atencion VARCHAR(255),
    descripcion TEXT,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ciudad_id) REFERENCES ciudades(id)
);


CREATE TABLE actividades (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    ciudad_id INT NOT NULL,
    direccion VARCHAR(255),
    horario VARCHAR(255),
    precio DECIMAL(10, 2),
    tipo_actividad VARCHAR(100),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ciudad_id) REFERENCES ciudades(id)
);

/*tablas relacionales muchos a muchos*/
CREATE TABLE reservas_hoteles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    hotel_id INT NOT NULL,
    fecha_reserva DATE NOT NULL,
    fecha_checkin DATE NOT NULL,
    fecha_checkout DATE NOT NULL,
    num_personas INT,
    estado VARCHAR(50) DEFAULT 'pendiente',
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (hotel_id) REFERENCES hoteles(id)
);


CREATE TABLE reservas_restaurantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    restaurante_id INT NOT NULL,
    fecha_reserva DATE NOT NULL,
    hora_reserva TIME NOT NULL,
    num_personas INT,
    estado VARCHAR(50) DEFAULT 'pendiente',
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (restaurante_id) REFERENCES restaurantes(id)
);

CREATE TABLE reservas_actividades (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    actividad_id INT NOT NULL,
    fecha_reserva DATE NOT NULL,
    hora_reserva TIME NOT NULL,
    num_personas INT,
    estado VARCHAR(50) DEFAULT 'pendiente',
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (actividad_id) REFERENCES actividades(id)
);


-- Insertar usuarios
INSERT INTO usuarios (nombre_completo, email, contrasena, fecha_nacimiento, telefono)
VALUES
('Juan Pérez', 'juan.perez@example.com', 'password123', '1990-01-15', '3001234567'),
('María García', 'maria.garcia@example.com', 'password123', '1985-05-20', '3001234568'),
('Carlos Rodríguez', 'carlos.rodriguez@example.com', 'password123', '1992-03-30', '3001234569'),
('Ana Martínez', 'ana.martinez@example.com', 'password123', '1995-07-22', '3001234570'),
('Sofía Moreno', 'sofia.moreno@example.com', 'password123', '1993-11-02', '3001234578');

-- Insertar ciudades
INSERT INTO ciudades (nombre, departamento)
VALUES
('Bogotá', 'Cundinamarca'),
('Medellín', 'Antioquia'),
('Cali', 'Valle del Cauca'),
('Barranquilla', 'Atlántico'),
('Cartagena', 'Bolívar'),
('Bucaramanga', 'Santander'),
('Pereira', 'Risaralda'),
('Manizales', 'Caldas'),
('Santa Marta', 'Magdalena'),
('Armenia', 'Quindío'),
('Neiva', 'Huila');

-- Insertar hoteles
INSERT INTO hoteles (nombre, direccion, ciudad_id, telefono, email, sitio_web, estrellas, descripcion)
VALUES
('Hotel Plaza', 'Calle 123 #45-67', 1, '3008765432', 'contacto@hotelplaza.com', 'http://hotelplaza.com', 4, 'Un hotel de lujo en el centro de Bogotá.'),
('Hotel Las Palmas', 'Carrera 10 #34-56', 2, '3008765433', 'reservas@laspalmas.com', 'http://laspalmas.com', 5, 'Resort todo incluido en Medellín.'),
('Hotel Miramar', 'Avenida Siempre Viva 123', 3, '3008765434', 'info@hotelmiramar.com', 'http://hotelmiramar.com', 3, 'Hotel acogedor en Cali.'),
('Hotel Caribe', 'Carrera 4 #56-78', 4, '3008765435', 'reservas@hotelcaribe.com', 'http://hotelcaribe.com', 4, 'Hotel de playa en Barranquilla.'),
('Hotel Colonial', 'Calle 5 #67-89', 5, '3008765436', 'info@hotelcolonial.com', 'http://hotelcolonial.com', 5, 'Hotel histórico en el centro de Cartagena.'),
('Hotel San Pedro', 'Calle 9 #12-34', 10, '3008765442', 'contacto@hotelsanpedro.com', 'http://hotelsanpedro.com', 3, 'Hotel familiar en Armenia.');

-- Insertar restaurantes
INSERT INTO restaurantes (nombre, direccion, ciudad_id, telefono, email, sitio_web, tipo_cocina, horario_atencion, descripcion)
VALUES
('Restaurante La Casona', 'Calle 89 #12-34', 1, '3012345678', 'reservas@lacasona.com', 'http://lacasona.com', 'Colombiana', '12:00-22:00', 'Comida típica colombiana en un ambiente acogedor.'),
('Restaurante El Sabor', 'Carrera 15 #45-56', 2, '3012345679', 'info@elsabor.com', 'http://elsabor.com', 'Internacional', '10:00-23:00', 'Fusión de sabores internacionales en Medellín.'),
('Restaurante Mirador', 'Avenida Principal #67-89', 3, '3012345680', 'contacto@mirador.com', 'http://mirador.com', 'Mariscos', '11:00-21:00', 'Especialidad en mariscos frescos.'),
('Restaurante La Playa', 'Calle del Sol #78-90', 4, '3012345681', 'reservas@laplaya.com', 'http://laplaya.com', 'Caribeña', '12:00-22:00', 'Comida caribeña frente al mar.'),
('Restaurante El Colonial', 'Carrera 10 #89-90', 5, '3012345682', 'info@elcolonial.com', 'http://elcolonial.com', 'Española', '13:00-23:00', 'Especialidades españolas en un ambiente elegante.'),
('Restaurante Tierra Verde', 'Calle 1 #23-45', 10, '3012345688', 'contacto@tierraverde.com', 'http://tierraverde.com', 'Vegetariana', '10:00-20:00', 'Opciones saludables y vegetarianas.');

-- Insertar actividades
INSERT INTO actividades (nombre, descripcion, ciudad_id, direccion, horario, precio, tipo_actividad)
VALUES
('Tour Histórico', 'Recorrido por los lugares históricos de la ciudad.', 1, 'Plaza Central', '09:00-17:00', 50.00, 'Cultural'),
('Excursión a la Montaña', 'Aventura en las montañas cercanas.', 2, 'Punto de Encuentro', '07:00-15:00', 120.00, 'Aventura'),
('Clase de Cocina', 'Aprende a preparar platos típicos.', 3, 'Escuela de Cocina', '10:00-14:00', 80.00, 'Gastronómica'),
('Paseo en Barco', 'Recorrido en barco por la bahía.', 4, 'Muelle Principal', '12:00-18:00', 100.00, 'Recreativa'),
('Tour de Arte Urbano', 'Visita a las principales obras de arte urbano.', 5, 'Punto de Encuentro', '09:00-12:00', 40.00, 'Cultural'),
('Caminata Ecológica', 'Descubre la flora y fauna local.', 10, 'Parque Nacional', '08:00-14:00', 30.00, 'Ecológica');

-- Insertar reservas de hoteles
INSERT INTO reservas_hoteles (usuario_id, hotel_id, fecha_reserva, fecha_checkin, fecha_checkout, num_personas, estado)
VALUES
(1, 1, '2023-07-01', '2023-07-15', '2023-07-20', 2, 'confirmada'),
(2, 2, '2023-07-02', '2023-07-18', '2023-07-22', 4, 'pendiente'),
(3, 3, '2023-07-03', '2023-07-20', '2023-07-25', 1, 'confirmada'),
(4, 4, '2023-07-04', '2023-07-10', '2023-07-15', 3, 'cancelada'),
(5, 5, '2023-07-05', '2023-07-12', '2023-07-18', 2, 'confirmada');

-- Insertar reservas de restaurantes
INSERT INTO reservas_restaurantes (usuario_id, restaurante_id, fecha_reserva, hora_reserva, num_personas, estado)
VALUES
(1, 1, '2023-07-10', '19:00:00', 2, 'confirmada'),
(2, 2, '2023-07-11', '20:00:00', 4, 'pendiente'),
(3, 3, '2023-07-12', '18:30:00', 1, 'confirmada'),
(4, 4, '2023-07-13', '21:00:00', 3, 'cancelada'),
(5, 5, '2023-07-14', '19:00:00', 2, 'confirmada');

-- Insertar reservas de actividades
INSERT INTO reservas_actividades (usuario_id, actividad_id, fecha_reserva, hora_reserva, num_personas, estado)
VALUES
(1, 1, '2023-07-15', '09:00:00', 2, 'confirmada'),
(2, 2, '2023-07-16', '07:00:00', 4, 'pendiente'),
(3, 3, '2023-07-17', '10:00:00', 1, 'confirmada'),
(4, 4, '2023-07-18', '12:00:00', 3, 'cancelada'),
(5, 5, '2023-07-19', '09:00:00', 2, 'confirmada');

select  r.*, u.nombre_completo, a.nombre as nombre_actividad, c.nombre
from reservas_actividades as r 
inner join usuarios as u 
on u.id = r.usuario_id
inner join actividades as a 
on a.id = r.actividad_id
inner join ciudades as c 
on c.id = a.ciudad_id
order by usuario_id

select u.nombre_completo, u.email, r.num_personas, r.estado, actividad_id
from reservas_actividades as r 
inner join usuarios as u 
on u.id = r.usuario_id
where r.usuario_id = 1

select r.usuario_id,u.nombre_completo,count(*) as nro_reservas
from reservas_actividades as r 
inner join usuarios as u 
on u.id = r.usuario_id
group by r.usuario_id ,u.nombre_completo
   
select r.usuario_id,u.nombre_completo, avg(r.num_personas) as nro_personas_promedio
from reservas_actividades as r 
inner join usuarios as u 
on u.id = r.usuario_id
group by r.usuario_id ,u.nombre_completo


Drop trigger  trigger_fecha_modificacion

DELIMITER $$
CREATE TRIGGER trigger_fecha_modificacion
BEFORE UPDATE ON usuarios
FOR EACH ROW
BEGIN
    SET NEW.fecha_modificacion = NOW();
END$$
DELIMITER ;

DELIMITER $$
CREATE FUNCTION calcular_edad(fecha_nacimiento DATE) 
RETURNS INT DETERMINISTIC
RETURN ((YEAR(CURDATE()) - YEAR(fecha_nacimiento))
         - (DATE_FORMAT(CURDATE(), '00-%m-%d') < 
            DATE_FORMAT(fecha_nacimiento, '00-%m-%d')));
$$
DELIMITER ;

DELIMITER $$
CREATE TRIGGER usuarios_bi_calcular_edad
BEFORE INSERT ON usuarios
FOR EACH ROW
BEGIN
  IF NEW.fecha_nacimiento IS NOT NULL THEN
    SET NEW.edad = calcular_edad(NEW.fecha_nacimiento);
  ELSE
    SET NEW.edad = NULL;
  END IF;
END$$
DELIMITER ;

select * from usuarios

UPDATE usuarios
SET contrasena = '12345'
where id = 1

ALTER TABLE usuarios 
ADD COLUMN edad INT;

INSERT INTO usuarios (nombre_completo, email, contrasena, fecha_nacimiento, telefono)
VALUES
('santiago duran', 'santiagrone@example.com', 'password123', '1990-09-16', '3017775722');


 
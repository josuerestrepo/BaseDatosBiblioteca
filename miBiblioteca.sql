CREATE DATABASE miBiblioteca

USE miBiblioteca

CREATE TABLE tipo_identidad(
tipo_id INT PRIMARY KEY IDENTITY(1,1),
descripcion VARCHAR(50)
);

CREATE TABLE clientes(
cliente_id INT PRIMARY KEY IDENTITY(1,1),
nombre VARCHAR(50),
correo VARCHAR (60),
telefono VARCHAR (20),
direccion VARCHAR(30),
identificacion VARCHAR(20),
tipo_id INT FOREIGN KEY  REFERENCES tipo_identidad(tipo_id)
);

CREATE TABLE referencias_personales(
cliente_id INT FOREIGN KEY REFERENCES clientes(cliente_id),
referencias_id INT PRIMARY KEY IDENTITY(1,1),
nombre VARCHAR(50),
correo VARCHAR (60),
telefono VARCHAR (20),
direccion VARCHAR(30),
parentesco VARCHAR(20),
identificacion VARCHAR(20)
);
CREATE TABLE categorias(
categoria_id INT PRIMARY KEY IDENTITY(1,1),
nombre_categoria VARCHAR(30) 
);
CREATE TABLE libros(
libros_id INT PRIMARY KEY IDENTITY(1,1),
cliente_id INT FOREIGN KEY REFERENCES clientes(cliente_id),
categoria_id INT FOREIGN KEY REFERENCES categorias(categoria_id),
nombre_libro VARCHAR(70),
precio INT,
cantidad INT,
estado_libro VARCHAR (10)
);

CREATE TABLE prestamos (
prestamos_id INT PRIMARY KEY IDENTITY(1,1),
cliente_id INT FOREIGN KEY REFERENCES clientes(cliente_id),
libros_id INT FOREIGN KEY REFERENCES libros(libros_id),
fecha_prestamo DATE,
fecha_entrega DATE,
estado_entrega VARCHAR(10),
estado_libro VARCHAR(10),
cantidad INT
);
CREATE TABLE compras (
compra_id INT PRIMARY KEY IDENTITY(1,1),
cliente_id INT FOREIGN KEY REFERENCES clientes(cliente_id),
libros_id INT FOREIGN KEY REFERENCES libros(libros_id),
cantidad INT
);




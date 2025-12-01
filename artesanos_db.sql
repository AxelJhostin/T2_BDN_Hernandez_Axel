-- -----------------------------------------------------
-- CONFIGURACIÓN INICIAL
-- -----------------------------------------------------
USE railway;
SET FOREIGN_KEY_CHECKS = 0;

-- -----------------------------------------------------
-- 1. BORRADO DE TABLAS (Limpieza total)
-- -----------------------------------------------------
DROP TABLE IF EXISTS `historial_stock`;
DROP TABLE IF EXISTS `auditoria_pedido`;
DROP TABLE IF EXISTS `resenas`;
DROP TABLE IF EXISTS `detalle_pedido`;
DROP TABLE IF EXISTS `lista_deseos`;
DROP TABLE IF EXISTS `producto_has_etiqueta`;
DROP TABLE IF EXISTS `pedido`;
DROP TABLE IF EXISTS `productos`;
DROP TABLE IF EXISTS `etiquetas`;
DROP TABLE IF EXISTS `categorias`;
DROP TABLE IF EXISTS `usuarios`;

-- -----------------------------------------------------
-- 2. CREACIÓN DE TABLAS (Estructura)
-- -----------------------------------------------------

-- Tabla Usuarios
CREATE TABLE `usuarios` (
  `idusuario` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NOT NULL,
  `contraseña` VARCHAR(200) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `rol` ENUM('vendedor', 'comprador') NOT NULL,
  `estado` ENUM('activo', 'inactivo') NOT NULL,
  PRIMARY KEY (`idusuario`),
  UNIQUE INDEX `email_UNIQUE` (`email` ASC)
) ENGINE = InnoDB;

-- Tabla Categorias
CREATE TABLE `categorias` (
  `idcategorias` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NULL,
  PRIMARY KEY (`idcategorias`)
) ENGINE = InnoDB;

-- Tabla Etiquetas
CREATE TABLE `etiquetas` (
  `idEtiquetas` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idEtiquetas`)
) ENGINE = InnoDB;

-- Tabla Productos
CREATE TABLE `productos` (
  `idProductos` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NOT NULL,
  `descripcion` TEXT NOT NULL,
  `precio` DECIMAL(10,2) NOT NULL,
  `stock` INT NOT NULL,
  `id_categoria` INT NOT NULL,
  `id_vendedor` INT NOT NULL,
  PRIMARY KEY (`idProductos`),
  CONSTRAINT `fk_productos_categorias`
    FOREIGN KEY (`id_categoria`)
    REFERENCES `categorias` (`idcategorias`),
  CONSTRAINT `fk_productos_vendedor`
    FOREIGN KEY (`id_vendedor`)
    REFERENCES `usuarios` (`idusuario`)
) ENGINE = InnoDB;

-- Tabla Pedido
CREATE TABLE `pedido` (
  `idPedido` INT NOT NULL AUTO_INCREMENT,
  `fecha` DATETIME NOT NULL,
  `estado` ENUM('pendiente', 'pagado', 'enviado', 'entregado', 'cancelado') NOT NULL,
  `total_total` DECIMAL(10,2) NOT NULL,
  `id_comprador` INT NOT NULL,
  PRIMARY KEY (`idPedido`),
  CONSTRAINT `fk_pedido_comprador`
    FOREIGN KEY (`id_comprador`)
    REFERENCES `usuarios` (`idusuario`)
) ENGINE = InnoDB;

-- Tabla Detalle_Pedido
CREATE TABLE `detalle_pedido` (
  `id_detalle` INT NOT NULL AUTO_INCREMENT,
  `cantidad` INT NOT NULL,
  `precio_unitario` DECIMAL(10,2) NOT NULL,
  `id_pedido` INT NOT NULL,
  `id_producto` INT NOT NULL,
  PRIMARY KEY (`id_detalle`),
  CONSTRAINT `fk_detalle_pedido`
    FOREIGN KEY (`id_pedido`)
    REFERENCES `pedido` (`idPedido`),
  CONSTRAINT `fk_detalle_producto`
    FOREIGN KEY (`id_producto`)
    REFERENCES `productos` (`idProductos`)
) ENGINE = InnoDB;

-- Tabla Lista_Deseos
CREATE TABLE `lista_deseos` (
  `id_lista` INT NOT NULL AUTO_INCREMENT,
  `fecha_agregado` DATETIME NOT NULL,
  `id_usuario` INT NOT NULL,
  `id_producto` INT NOT NULL,
  PRIMARY KEY (`id_lista`),
  CONSTRAINT `fk_lista_usuario`
    FOREIGN KEY (`id_usuario`)
    REFERENCES `usuarios` (`idusuario`),
  CONSTRAINT `fk_lista_producto`
    FOREIGN KEY (`id_producto`)
    REFERENCES `productos` (`idProductos`)
) ENGINE = InnoDB;

-- Tabla Resenas
CREATE TABLE `resenas` (
  `id_resena` INT NOT NULL AUTO_INCREMENT,
  `id_usuario` INT NOT NULL,
  `calificacion` INT NOT NULL,
  `comentario` TEXT NOT NULL,
  `fecha` DATETIME NOT NULL,
  `id_producto` INT NOT NULL,
  PRIMARY KEY (`id_resena`),
  CONSTRAINT `fk_resena_usuario`
    FOREIGN KEY (`id_usuario`)
    REFERENCES `usuarios` (`idusuario`),
  CONSTRAINT `fk_resena_producto`
    FOREIGN KEY (`id_producto`)
    REFERENCES `productos` (`idProductos`)
) ENGINE = InnoDB;

-- Tabla Auditoria_Pedido
CREATE TABLE `auditoria_pedido` (
  `id_auditoria` INT NOT NULL AUTO_INCREMENT,
  `id_pedido` INT NOT NULL,
  `estado_anterior` VARCHAR(45) NOT NULL,
  `estado_nuevo` VARCHAR(45) NOT NULL,
  `fecha_cambio` DATETIME NOT NULL,
  PRIMARY KEY (`id_auditoria`),
  CONSTRAINT `fk_auditoria_pedido`
    FOREIGN KEY (`id_pedido`)
    REFERENCES `pedido` (`idPedido`)
) ENGINE = InnoDB;

-- Tabla Historial_Stock
CREATE TABLE `historial_stock` (
  `id_historial` INT NOT NULL AUTO_INCREMENT,
  `id_producto` INT NOT NULL,
  `cantidad` INT NOT NULL,
  `motivo` VARCHAR(100) NOT NULL,
  `fecha` DATETIME NOT NULL,
  PRIMARY KEY (`id_historial`),
  CONSTRAINT `fk_historial_producto`
    FOREIGN KEY (`id_producto`)
    REFERENCES `productos` (`idProductos`)
) ENGINE = InnoDB;

-- Tabla Producto_has_Etiqueta
CREATE TABLE `producto_has_etiqueta` (
  `id_producto` INT NOT NULL,
  `id_etiqueta` INT NOT NULL,
  PRIMARY KEY (`id_producto`, `id_etiqueta`),
  CONSTRAINT `fk_etiqueta_producto`
    FOREIGN KEY (`id_producto`)
    REFERENCES `productos` (`idProductos`),
  CONSTRAINT `fk_etiqueta_etiqueta`
    FOREIGN KEY (`id_etiqueta`)
    REFERENCES `etiquetas` (`idEtiquetas`)
) ENGINE = InnoDB;

SET FOREIGN_KEY_CHECKS = 1;

-- -----------------------------------------------------
-- 3. CARGA DE DATOS (Inserts)
-- -----------------------------------------------------

-- Insertar Usuarios
INSERT INTO usuarios (nombre, email, contraseña, rol, estado) VALUES 
('Juan Artesano', 'juan@artesano.com', '12345', 'vendedor', 'activo'),
('Maria Tejidos', 'maria@tejidos.com', '54321', 'vendedor', 'activo'),
('Carlos Comprador', 'carlos@mail.com', 'abcde', 'comprador', 'activo'),
('Ana Cliente', 'ana@mail.com', 'fghij', 'comprador', 'activo');

-- Insertar Categorias
INSERT INTO categorias (nombre) VALUES ('Joyería'), ('Textiles'), ('Cerámica');

-- Insertar Etiquetas
INSERT INTO etiquetas (nombre) VALUES ('Hecho a mano'), ('Oferta'), ('Ecofriendly');

-- Insertar Productos
INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria, id_vendedor) VALUES 
('Collar de Plata', 'Collar hecho a mano', 50.00, 10, 1, 1),
('Poncho de Lana', 'Poncho tradicional', 80.00, 5, 2, 2),
('Jarrón de Barro', 'Jarrón pintado', 25.00, 20, 3, 1);

-- Insertar Relaciones Producto-Etiqueta
INSERT INTO producto_has_etiqueta (id_producto, id_etiqueta) VALUES (1, 1), (1, 2), (2, 1), (2, 3);

-- Insertar Lista de Deseos
INSERT INTO lista_deseos (id_usuario, id_producto, fecha_agregado) VALUES (3, 2, NOW());

-- Insertar Pedidos
INSERT INTO pedido (id_comprador, fecha, estado, total_total) VALUES 
(3, '2023-11-01 10:00:00', 'entregado', 130.00),
(4, '2023-11-20 15:30:00', 'pendiente', 25.00);

-- Insertar Detalle Pedido
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES 
(1, 1, 1, 50.00), (1, 2, 1, 80.00), (2, 3, 1, 25.00);

-- Insertar Reseñas
INSERT INTO resenas (id_usuario, id_producto, calificacion, comentario, fecha) VALUES 
(3, 1, 5, 'Hermoso collar', NOW());

-- Insertar Auditoría
INSERT INTO auditoria_pedido (id_pedido, estado_anterior, estado_nuevo, fecha_cambio) VALUES 
(1, 'pendiente', 'pagado', '2023-11-01 10:05:00');

-- Insertar Historial Stock
INSERT INTO historial_stock (id_producto, cantidad, motivo, fecha) VALUES 
(1, -1, 'Venta Pedido #1', '2023-11-01 10:00:00');
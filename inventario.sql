-- Ejercicio demostrativo compatible con SQLite.
PRAGMA foreign_keys = ON;
CREATE TABLE categorias (id INTEGER PRIMARY KEY, nombre TEXT NOT NULL UNIQUE);
CREATE TABLE productos (id INTEGER PRIMARY KEY, nombre TEXT NOT NULL, categoria_id INTEGER NOT NULL REFERENCES categorias(id), stock INTEGER NOT NULL CHECK (stock >= 0));
INSERT INTO categorias VALUES (1,'Accesorios'),(2,'Electrónica');
INSERT INTO productos VALUES (1,'Teclado',1,3),(2,'Monitor',2,12),(3,'Cable USB',1,5),(4,'Mouse',1,9);
SELECT p.nombre, c.nombre AS categoria, p.stock FROM productos p JOIN categorias c ON p.categoria_id=c.id WHERE p.stock<=5 ORDER BY p.stock;

-- Script para actualizar el constraint de la tabla equipos
-- Ejecutar este script en phpMyAdmin o MySQL Workbench

-- 1. Eliminar constraint viejo
ALTER TABLE equipos DROP CONSTRAINT chk_estado;

-- 2. Actualizar datos existentes (por si hay registros con tilde)
UPDATE equipos SET estado = 'En Reparacion' WHERE estado = 'En Reparación';

-- 3. Crear nuevo constraint sin acento
ALTER TABLE equipos ADD CONSTRAINT chk_estado CHECK (
    estado IN ('Disponible', 'En Reparacion', 'Dado de Baja')
);

-- Verificar que el constraint se creó correctamente
SELECT * FROM information_schema.TABLE_CONSTRAINTS 
WHERE CONSTRAINT_SCHEMA = 'inventario_db' 
AND TABLE_NAME = 'equipos' 
AND CONSTRAINT_NAME = 'chk_estado';

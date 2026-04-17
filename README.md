# Sistema de Gestión de Instalaciones - Cable TV 📺

Este proyecto presenta el diseño y modelado de una base de datos relacional para una empresa prestadora de servicios de instalación de televisión por cable. El sistema permite gestionar de manera eficiente el flujo de trabajo entre operadoras, clientes y personal técnico.

## 📊 Descripción del Proyecto
El objetivo principal es mantener un registro exhaustivo de los pedidos de instalación, su trazabilidad de estados, la asignación de instaladores y el resultado de las visitas técnicas.

### Características principales:
* **Gestión de Pedidos:** Registro de fechas de solicitud, compromiso y vinculación con distintas cableoperadoras.
* **Control de Visitas:** Seguimiento detallado de cada visita técnica, incluyendo instalador asignado, fecha, hora y observaciones.
* **Normalización de Resultados:** Codificación de los resultados de visita para facilitar la generación de reportes operativos.
* **Trazabilidad de Estados:** Historial de cambios de estado tanto para pedidos como para reclamos.

## 🛠️ Tecnologías y Metodología
* **Modelado Conceptual:** Diagrama Entidad-Relación (DER).
* **Modelado Lógico:** Diseño de tablas con integridad referencial y definición de tipos de datos.
* **Motor de BD Sugerido:** MySQL.

## 📐 Esquema de la Base de Datos
El modelo se divide en entidades principales como:
1. **Persona/Cliente/Empleado:** Manejo de datos personales y roles dentro del sistema.
2. **Pedidos y Servicios:** Relación entre el tipo de servicio solicitado y la operadora responsable.
3. **Visitas y Resultados:** Registro del trabajo de campo y su efectividad.

   [Diagrama Entidad Relación](./diagramacorreccion.png)

## 🔍 Consultas SQL de Ejemplo
El sistema permite realizar análisis de datos tales como:

```sql
-- Listar pedidos pendientes con su estado actual
SELECT p.id_pedido, p.fecha_solicitud, e.nombre AS estado_actual
FROM pedidos p
JOIN pedidosEstado pe ON p.id_pedido = pe.id_pedido
JOIN estadoP e ON pe.id_estado = e.id_estado
WHERE e.nombre = 'Pendiente';

-- Contar pedidos realizados por cada cliente
SELECT dni_cliente, COUNT(*) as total_pedidos
FROM pedidos
GROUP BY dni_cliente;

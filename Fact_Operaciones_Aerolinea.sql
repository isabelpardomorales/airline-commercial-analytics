USE AEROLINEA
--CASO PRACTICO 
SELECT v.vuelo_id,
       v.codigo_vuelo,
       v.origen,
       v.destino,
       v.fecha_salida,
       v.capacidad_asientos,
       v.estado_vuelo,
       v.minutos_retraso,
       r.reserva_id,
       r.fecha_compra,
       r.clase,
       r.precio_billete,
       r.equipaje_extra_usd,
       r.canal_venta,
       r.estado_reserva,
       p.pasajero_id,
       UPPER(LEFT(p.nombre, 1)) + SUBSTRING(p.nombre, 2, LEN(p.nombre)) AS nombre,
       p.pais,
       p.nivel_fidelidad,
       p.fecha_registro,

       -- Ingreso real
       CASE WHEN r.estado_reserva IN ('Confirmado', 'No-Show')
            THEN r.precio_billete + r.equipaje_extra_usd
            ELSE 0
       END AS ingreso_real,

       -- Ingreso perdido
       CASE WHEN r.estado_reserva = 'Cancelado'
            THEN r.precio_billete + r.equipaje_extra_usd
            ELSE 0
       END AS ingreso_perdido,

       -- Antelación de compra
       DATEDIFF(DAY, r.fecha_compra, v.fecha_salida) AS antelacion_compra,

       -- Ruta completa
       CONCAT(v.origen, ' - ', v.destino) AS ruta_completa,

       -- Estado operativo
       CASE WHEN v.estado_vuelo = 'Cancelado' THEN 'No operado'
            WHEN v.estado_vuelo = 'Completado' THEN 'Operado sin retraso'
            WHEN v.estado_vuelo = 'Retrasado' THEN 'Operado con retraso'
       END AS estado_operativo

FROM vuelos v
LEFT JOIN reservas r ON v.vuelo_id = r.vuelo_id
LEFT JOIN pasajeros p ON r.pasajero_id = p.pasajero_id
WHERE v.fecha_salida >= '2026-01-01'
AND v.fecha_salida < '2026-03-01';
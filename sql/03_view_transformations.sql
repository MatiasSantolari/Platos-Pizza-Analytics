CREATE VIEW transformacion_datos_platos_pizza AS
WITH tabla_order_category AS(
	-- nueva columna order_category
	SELECT order_id, -- count(order_id) as pizzas_distintas_pedidas, sum(quantity) as pizzas_pedidas, 
    CASE WHEN sum(quantity) >= 2 THEN 'Orden Familiar' ELSE 'Orden Individual' END AS order_category
	FROM historico_ventas
	GROUP BY order_id
),
catalogo_con_percentil AS (
	SELECT DISTINCT
		pizza_id, -- unit_price, 
        PERCENT_RANK() OVER (ORDER BY unit_price) AS percentil
	FROM historico_ventas
),
cant_ingredientes as(
	SELECT order_id, order_details_id,
    (char_length(hv.pizza_ingredients) - char_length(REPLACE(hv.pizza_ingredients, ',', '')) + 1) AS cantidad_ingredientes
	FROM historico_ventas as hv
)
SELECT 
	hv.order_id, hv.order_details_id, hv.pizza_id, hv.quantity, hv.unit_price, hv.total_price,
    hv.pizza_size, hv.pizza_category, hv.pizza_ingredients, hv.pizza_name, ci.cantidad_ingredientes,
    toc.order_category, hv.order_date, DATE_FORMAT(hv.order_date, '%Y/%m') AS anio_mes, hv.order_time, HOUR(hv.order_time) AS order_time_hour,
	CASE WHEN ci.cantidad_ingredientes <= 4 THEN 'Pizza Simple'
		ELSE 'Pizza Compuesta' END AS type_pizza,
    CASE WHEN percentil <=0.33 THEN 'Economica'
		WHEN percentil <=0.66 THEN 'Tradicional'
		ELSE 'Premium'
		END AS rango_precio
FROM historico_ventas AS hv
LEFT JOIN tabla_order_category AS toc ON (hv.order_id = toc.order_id)
LEFT JOIN catalogo_con_percentil AS ccp ON hv.pizza_id = ccp.pizza_id
LEFT JOIN cant_ingredientes AS ci ON (hv.order_id = ci.order_id AND hv.order_details_id = ci.order_details_id)
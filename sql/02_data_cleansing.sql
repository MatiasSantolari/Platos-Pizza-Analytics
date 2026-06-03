UPDATE historico_ventas
SET order_date = str_to_date(order_date, '%d/%m/%Y'),
	order_time = str_to_date(order_time, '%H:%i:%s'),
    unit_price = replace(unit_price,',','.'),
    total_price = replace(total_price,',','.');
ALTER TABLE historico_ventas MODIFY order_date DATE, MODIFY order_time TIME;
ALTER TABLE historico_ventas MODIFY unit_price DECIMAL(10, 2), MODIFY total_price DECIMAL(10, 2);
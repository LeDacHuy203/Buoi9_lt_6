CREATE DATABASE Buoi9_lt_6;

CREATE TABLE products
(
    product_id  SERIAL PRIMARY KEY,
    name        VARCHAR(100),
    price       NUMERIC(10, 2),
    category_id INT
);


INSERT INTO products(name, price, category_id)
VALUES ('Laptop', 1000, 1),
       ('Mouse', 50, 1),
       ('Keyboard', 100, 1),
       ('Phone', 800, 2),
       ('Tablet', 500, 2);

SELECT * FROM products;

CREATE OR REPLACE PROCEDURE update_product_price
(
    p_category_id INT,
    p_increase_percent NUMERIC
)
    LANGUAGE plpgsql
AS $$
DECLARE
    product_record RECORD;
    new_price NUMERIC;
BEGIN

    -- Duyệt từng sản phẩm trong category
    FOR product_record IN
        SELECT *
        FROM Products
        WHERE category_id = p_category_id
        LOOP

            -- Tính giá mới
            new_price :=
                    product_record.price
                        + product_record.price * p_increase_percent / 100;


            -- Cập nhật giá
            UPDATE Products
            SET price = new_price
            WHERE product_id = product_record.product_id;


        END LOOP;

END;
$$;

CALL update_product_price(1,10);

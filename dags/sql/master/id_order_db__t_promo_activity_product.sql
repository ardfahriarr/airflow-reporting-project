-- Source: id_order_db.t_promo_activity_product
-- Load type: FULL

SELECT
    `id`,
    `tenant_code`,
    `org_code`,
    `activity_code`,
    `seq_num`,
    `category_code`,
    `category_name`,
    `brand_code`,
    `brand_name`,
    `product_tag`,
    `create_user`,
    `create_time`,
    `update_user`,
    `update_time`
FROM `id_order_db`.`t_promo_activity_product`;

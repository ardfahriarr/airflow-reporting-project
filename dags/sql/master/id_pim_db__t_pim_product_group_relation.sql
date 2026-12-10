-- Source: id_pim_db.t_pim_product_group_relation
-- Load type: FULL

SELECT
    `id`,
    `tenant_code`,
    `org_code`,
    `product_code`,
    `sku_code`,
    `relation_product_code`,
    `relation_sku_code`,
    `allocation_price`,
    `is_main`,
    `qty`,
    `update_time`,
    `create_time`,
    `create_user`,
    `update_user`,
    `logic_delete`,
    `business_type`
FROM `id_pim_db`.`t_pim_product_group_relation`;

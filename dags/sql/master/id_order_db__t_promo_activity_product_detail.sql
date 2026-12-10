-- Source: id_order_db.t_promo_activity_product_detail
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `ACTIVITY_CODE`,
    `PRODUCT_CODE`,
    `SPU_NAME`,
    `SKU_CODE`,
    `SKU_NAME`,
    `ORG_CODE`,
    `ORG_NAME`,
    `COMBINE_SKU_CODE`,
    `COMBINE_SKU_NAME`,
    `PROMO_PRICE`,
    `SEQ_NUM`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `LOGIC_DELETE`,
    `IMPORT_TYPE`,
    `type`,
    `EXTEND_PARAM`
FROM `id_order_db`.`t_promo_activity_product_detail`;

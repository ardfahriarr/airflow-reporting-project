-- Source: id_pim_db.t_pim_price
-- Load type: FULL

SELECT
    `ID`,
    `PRICE_CODE`,
    `RELATION_CODE`,
    `CHANNEL_CODE`,
    `REGION_CODE`,
    `LEVEL_ONE`,
    `LEVEL_TWO`,
    `PRODUCT_PRICE`,
    `SALE_PRICE`,
    `PRICE_TYPE`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `TENANT_CODE`,
    `ORG_CODE`,
    `DOMAIN_CODE`,
    `STATUS`
FROM `id_pim_db`.`t_pim_price`;

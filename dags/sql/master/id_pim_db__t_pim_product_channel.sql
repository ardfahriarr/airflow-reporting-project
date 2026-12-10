-- Source: id_pim_db.t_pim_product_channel
-- Load type: FULL

SELECT
    `ID`,
    `PRODUCT_CODE`,
    `SHOP_CODE`,
    `CHANNEL_PRODUCT_CODE`,
    `EXTEND_PARAMS`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `TENANT_CODE`,
    `ORG_CODE`,
    `DOMAIN_CODE`,
    `STATUS`,
    `CATEGORY_ID`,
    `PUBLISH_TIME`,
    `PUBLISH_SUCCESS_TIME`,
    `CHANNEL_STATUS`,
    `CHANNEL_PRODUCT_NO`,
    `LATEST_PULL_TIME`,
    `SELLER_SPU`,
    `listing_status`
FROM `id_pim_db`.`t_pim_product_channel`;

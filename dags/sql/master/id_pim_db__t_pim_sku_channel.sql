-- Source: id_pim_db.t_pim_sku_channel
-- Load type: FULL

SELECT
    `ID`,
    `SKU_CODE`,
    `SHOP_CODE`,
    `CHANNEL_SKU_CODE`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `TENANT_CODE`,
    `ORG_CODE`,
    `DOMAIN_CODE`,
    `STATUS`,
    `PRODUCT_CODE`,
    `EXTEND_PARAMS`,
    `PUBLISH_TIME`,
    `PUBLISH_SUCCESS_TIME`,
    `CHANNEL_STATUS`,
    `CHANNEL_SKU_TYPE`,
    `CHANNEL_PRODUCT_NO`,
    `LATEST_PULL_TIME`,
    `CHANNEL_SKU_NO`,
    `LATEST_OPERATE_STATUS`,
    `SELLER_SPU`,
    `SELLER_SKU`,
    `CHANNEL_EXT_CODE`,
    `listing_status`
FROM `id_pim_db`.`t_pim_sku_channel`;

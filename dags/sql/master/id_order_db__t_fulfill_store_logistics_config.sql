-- Source: id_order_db.t_fulfill_store_logistics_config
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `DOMAIN_CODE`,
    `CHANNEL_CODE`,
    `ORG_CODE`,
    `STORE_CODE`,
    `EXTERNAL_STORE_CODE`,
    `DEFAULT_LOGISTIC_CODE`,
    `IS_VALID`,
    `CREATE_TIME`,
    `CREATE_USER`,
    `UPDATE_TIME`,
    `UPDATE_USER`,
    `SUPPORT_LOGISTIC_CODES`
FROM `id_order_db`.`t_fulfill_store_logistics_config`;

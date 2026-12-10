-- Source: id_payment_db.t_payment_tenant_channel_config
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `APP_ID`,
    `CHANNEL_ID`,
    `CONFIG_NAME`,
    `CONFIG_DES`,
    `CONFIG_SHOW`,
    `CONFIG_INDEX`,
    `CONFIG_KEY`,
    `CONFIG_TYPE`,
    `CONFIG_VALUE`,
    `CONFIG_VALUE_SHOW`,
    `CONFIG_FILE`,
    `ENVIRONMENT`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `LOGIC_DELETE`,
    `CHANNEL_CODE`,
    `STORE_CODE`,
    `CHANNEL_TYPE`,
    `PAYMENT_TYPE`,
    `ATTRIBUTE_TYPE`,
    `CONFIG_PROMPT`,
    `REQUIRED`
FROM `id_payment_db`.`t_payment_tenant_channel_config`;

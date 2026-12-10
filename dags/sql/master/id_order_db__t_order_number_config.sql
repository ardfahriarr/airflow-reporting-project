-- Source: id_order_db.t_order_number_config
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `DOMAIN_CODE`,
    `CHANNEL_CODE`,
    `ORG_CODE`,
    `RULE`,
    `PRE_CODE`,
    `BUSINESS_TYPE`,
    `CREATE_TIME`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `UPDATE_USER`,
    `IS_DEFINE`,
    `DEFINE_SCRIPT`
FROM `id_order_db`.`t_order_number_config`;

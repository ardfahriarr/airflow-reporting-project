-- Source: id_order_db.t_fulfill_order_setting
-- Load type: FULL

SELECT
    `ID`,
    `DOMAIN_CODE`,
    `TENANT_CODE`,
    `ORG_CODE`,
    `CHANNEL_CODE`,
    `API_NAME`,
    `RULE`,
    `ENABLE`,
    `CREATE_USER`,
    `UPDATE_USER`,
    `CREATE_TIME`,
    `UPDATE_TIME`
FROM `id_order_db`.`t_fulfill_order_setting`;

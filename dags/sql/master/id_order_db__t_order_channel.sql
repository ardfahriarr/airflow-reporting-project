-- Source: id_order_db.t_order_channel
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `DOMAIN_CODE`,
    `CHANNEL_CODE`,
    `ORG_CODE`,
    `DEAL_TYPE`,
    `CHANNEL`,
    `IS_VALID`,
    `USER_NAME`,
    `USER_CODE`,
    `CREATE_TIME`,
    `UPDATE_TIME`,
    `DELETE_TIME`,
    `CREATE_USER`,
    `UPDATE_USER`
FROM `id_order_db`.`t_order_channel`;

-- Source: id_payment_db.t_payment_tenant_channel_grant
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `CHANNEL_TYPE`,
    `STATUS`,
    `LOGIC_DELETE`,
    `CHANNEL_CODE`,
    `STORE_CODE`,
    `CURRENCY`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`
FROM `id_payment_db`.`t_payment_tenant_channel_grant`;

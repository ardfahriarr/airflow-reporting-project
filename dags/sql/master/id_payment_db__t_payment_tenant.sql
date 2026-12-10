-- Source: id_payment_db.t_payment_tenant
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `TENANT_NAME`,
    `APP_ID`,
    `VALID_BEGIN`,
    `VALID_END`,
    `TENANT_PUBLIC_KEY`,
    `TENANT_STATUS`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `LOGIC_DELETE`,
    `PAYMENT_PRIVATE_KEY`,
    `PAYMENT_PUBLIC_KEY`
FROM `id_payment_db`.`t_payment_tenant`;

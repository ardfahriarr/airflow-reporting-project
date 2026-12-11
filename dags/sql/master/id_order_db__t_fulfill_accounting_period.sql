-- Source: id_order_db.t_fulfill_accounting_period
-- Load type: FULL

SELECT
    `ID`,
    `DOMAIN_CODE`,
    `TENANT_CODE`,
    `PERIOD_CODE`,
    `PERIOD_YEAR`,
    `PERIOD_START_TIME`,
    `PERIOD_END_TIME`,
    `CREATE_TIME`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `UPDATE_USER`
FROM `id_order_db`.`t_fulfill_accounting_period`;

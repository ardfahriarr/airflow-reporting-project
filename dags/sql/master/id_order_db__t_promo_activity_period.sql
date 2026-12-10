-- Source: id_order_db.t_promo_activity_period
-- Load type: FULL

SELECT
    `ID`,
    `DOMAIN_CODE`,
    `TENANT_CODE`,
    `ORG_CODE`,
    `ACTIVITY_CODE`,
    `BEGIN_PERIOD`,
    `END_PERIOD`,
    `INTERVAL_WEEK`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `LOGIC_DELETE`
FROM `id_order_db`.`t_promo_activity_period`;

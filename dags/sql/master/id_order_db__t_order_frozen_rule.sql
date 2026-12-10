-- Source: id_order_db.t_order_frozen_rule
-- Load type: FULL

SELECT
    `ID`,
    `DOMAIN_CODE`,
    `TENANT_CODE`,
    `ORG_CODE`,
    `FROZEN_CODE`,
    `RULE`,
    `OPEN_STATUS`,
    `CREATE_USER`,
    `UPDATE_USER`,
    `CREATE_TIME`,
    `UPDATE_TIME`
FROM `id_order_db`.`t_order_frozen_rule`;

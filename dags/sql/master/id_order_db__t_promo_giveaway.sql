-- Source: id_order_db.t_promo_giveaway
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `ACTIVITY_CODE`,
    `GIVEAWAY_CODE`,
    `GIVEAWAY_NAME`,
    `GIVEAWAY_NUM`,
    `GIVEAWAY_TYPE`,
    `RANK_PARAM`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `LOGIC_DELETE`,
    `ops_type`,
    `GIVEAWAY_SORT`
FROM `id_order_db`.`t_promo_giveaway`;

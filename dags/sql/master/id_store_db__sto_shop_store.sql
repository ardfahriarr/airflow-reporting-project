-- Source: id_store_db.sto_shop_store
-- Load type: FULL

SELECT
    `id`,
    `domain_code`,
    `tenant_code`,
    `org_code`,
    `shop_code`,
    `store_code`,
    `channel_store_code`,
    `status`,
    `create_user`,
    `create_time`,
    `update_user`,
    `update_time`,
    `channel_store_status`,
    `shelve_id`,
    `latitude`,
    `longitude`,
    `channel_fail_message`,
    `wait_shelve_time`,
    `wait_off_shelve_time`,
    `on_shelve_time`,
    `off_shelve_time`,
    `remark`,
    `remark1`,
    `last_sync_time`
FROM `id_store_db`.`sto_shop_store`;

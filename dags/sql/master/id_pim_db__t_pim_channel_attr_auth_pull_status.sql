-- Source: id_pim_db.t_pim_channel_attr_auth_pull_status
-- Load type: FULL

SELECT
    `id`,
    `tenant_code`,
    `channel_code`,
    `shop_code`,
    `auth_shop_code`,
    `status`,
    `blocking_flag`,
    `blocking_reason`,
    `trigger_source`,
    `last_success_time`,
    `last_trigger_time`,
    `last_finish_time`,
    `valid_days_snapshot`,
    `run_id`,
    `last_error_msg`,
    `create_time`,
    `update_time`
FROM `id_pim_db`.`t_pim_channel_attr_auth_pull_status`;

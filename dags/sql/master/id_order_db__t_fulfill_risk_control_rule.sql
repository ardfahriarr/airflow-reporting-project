-- Source: id_order_db.t_fulfill_risk_control_rule
-- Load type: FULL

SELECT
    `id`,
    `domain_code`,
    `tenant_code`,
    `org_code`,
    `channel_code`,
    `create_time`,
    `update_time`,
    `create_user`,
    `update_user`,
    `risk_control_type`,
    `risk_control_dimension`,
    `risk_control_value`,
    `risk_control_member_identity_code`,
    `risk_control_member_name`,
    `risk_control_member_mobile`,
    `risk_control_member_address`
FROM `id_order_db`.`t_fulfill_risk_control_rule`;

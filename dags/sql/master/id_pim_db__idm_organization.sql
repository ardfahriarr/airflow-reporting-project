-- Source: id_pim_db.idm_organization
-- Load type: FULL

SELECT
    `id`,
    `domain_code`,
    `tenant_code`,
    `org_code`,
    `org_name`,
    `org_parent`,
    `status`,
    `create_user`,
    `create_time`,
    `update_user`,
    `update_time`,
    `logic_delete`,
    `org_type`,
    `org_level`,
    `org_path`
FROM `id_pim_db`.`idm_organization`;

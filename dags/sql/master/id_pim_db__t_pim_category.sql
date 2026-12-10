-- Source: id_pim_db.t_pim_category
-- Load type: FULL

SELECT
    `ID`,
    `CATEGORY_CODE`,
    `CATEGORY_PARENT_CODE`,
    `CATEGORY_NAME`,
    `MEDIA_LINK`,
    `EXT_CODE`,
    `EXTEND_PARAMS`,
    `SORT`,
    `CATEGORY_PATH`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `LOGIC_DELETE`,
    `TENANT_CODE`,
    `LOGIC_DELETE_FLAG`,
    `DOMAIN_CODE`,
    `ORG_CODE`
FROM `id_pim_db`.`t_pim_category`;

-- Source: id_masterdata_db.t_masterdata_district
-- Load type: FULL

SELECT
    `ID`,
    `DISTRICT_CODE`,
    `DISTRICT_PCODE`,
    `DISTRICT_NAME`,
    `LEVEL`,
    `TENANT_CODE`,
    `STATE`,
    `UPDATE_TIME`,
    `UPDATE_USER`,
    `CREATE_TIME`,
    `CREATE_USER`,
    `DISTRICT_MATCH`
FROM `id_masterdata_db`.`t_masterdata_district`;

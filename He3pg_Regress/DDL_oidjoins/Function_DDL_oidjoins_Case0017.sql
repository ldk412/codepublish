-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_ts_parser 表中的 prsnamespace 是否存在无效的外键引用
SELECT ctid, prsnamespace
FROM pg_catalog.pg_ts_parser fk
WHERE prsnamespace != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_namespace pk WHERE pk.oid = fk.prsnamespace);
-- 预期结果：(0 rows)
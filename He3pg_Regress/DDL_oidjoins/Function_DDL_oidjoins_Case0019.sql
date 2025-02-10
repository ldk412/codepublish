-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_type 表中的 typrelid 是否存在无效的外键引用
SELECT ctid, typrelid
FROM pg_catalog.pg_type fk
WHERE typrelid != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_class pk WHERE pk.oid = fk.typrelid);
-- 预期结果：(0 rows)

-- 检查 pg_type 表中的 typelem 是否存在无效的外键引用
SELECT ctid, typelem
FROM pg_catalog.pg_type fk
WHERE typelem != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_type pk WHERE pk.oid = fk.typelem);
-- 预期结果：(0 rows)
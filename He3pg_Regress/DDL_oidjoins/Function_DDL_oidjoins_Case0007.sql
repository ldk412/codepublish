-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_constraint 表中的 connamespace 是否存在无效的外键引用
SELECT ctid, connamespace
FROM pg_catalog.pg_constraint fk
WHERE connamespace != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_namespace pk WHERE pk.oid = fk.connamespace);
-- 预期结果：(0 rows)

-- 检查 pg_constraint 表中的 conrelid 是否存在无效的外键引用
SELECT ctid, conrelid
FROM pg_catalog.pg_constraint fk
WHERE conrelid != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_class pk WHERE pk.oid = fk.conrelid);
-- 预期结果：(0 rows)
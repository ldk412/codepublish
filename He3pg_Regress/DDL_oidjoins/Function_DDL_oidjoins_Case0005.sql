-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_cast 表中的 castsource 是否存在无效的外键引用
SELECT ctid, castsource
FROM pg_catalog.pg_cast fk
WHERE castsource != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_type pk WHERE pk.oid = fk.castsource);
-- 预期结果：(0 rows)

-- 检查 pg_cast 表中的 casttarget 是否存在无效的外键引用
SELECT ctid, casttarget
FROM pg_catalog.pg_cast fk
WHERE casttarget != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_type pk WHERE pk.oid = fk.casttarget);
-- 预期结果：(0 rows)
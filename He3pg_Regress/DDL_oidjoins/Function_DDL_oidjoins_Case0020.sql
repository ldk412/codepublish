-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_constraint 表中的 conpfeqop 是否存在无效的外键引用
SELECT ctid, conpfeqop
FROM (SELECT ctid, unnest(conpfeqop) AS conpfeqop FROM pg_catalog.pg_constraint) fk
WHERE conpfeqop != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_operator pk WHERE pk.oid = fk.conpfeqop);
-- 预期结果：(0 rows)

-- 检查 pg_constraint 表中的 conppeqop 是否存在无效的外键引用
SELECT ctid, conppeqop
FROM (SELECT ctid, unnest(conppeqop) AS conppeqop FROM pg_catalog.pg_constraint) fk
WHERE conppeqop != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_operator pk WHERE pk.oid = fk.conppeqop);
-- 预期结果：(0 rows)
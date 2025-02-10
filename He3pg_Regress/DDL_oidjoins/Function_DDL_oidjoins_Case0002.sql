-- @testpoint: Regress, Function, DDL_oidjoins
-- @owner:jiamin
-- 检查 pg_am 表中的 amhandler 是否存在无效的外键引用
SELECT ctid, amhandler
FROM pg_catalog.pg_am fk
WHERE amhandler != 0 AND
      NOT EXISTS(SELECT 1 FROM pg_catalog.pg_proc pk WHERE pk.oid = fk.amhandler);
-- 预期结果：(0 rows)
-- @testpoint: Regress, Function, Procedure_Drop_Operator
-- @owner: huangwei
-- 验证操作符的完整性，预期成功
SELECT  ctid, oprcom
FROM    pg_catalog.pg_operator fk
WHERE   oprcom != 0 AND
        NOT EXISTS(SELECT 1 FROM pg_catalog.pg_operator pk WHERE pk.oid = fk.oprcom);
-- 预期输出：
--  ctid | oprcom 
-- ------+--------
-- (0 rows)

SELECT  ctid, oprnegate
FROM    pg_catalog.pg_operator fk
WHERE   oprnegate != 0 AND
        NOT EXISTS(SELECT 1 FROM pg_catalog.pg_operator pk WHERE pk.oid = fk.oprnegate);
-- 预期输出：
--  ctid | oprnegate 
-- ------+-----------
-- (0 rows)
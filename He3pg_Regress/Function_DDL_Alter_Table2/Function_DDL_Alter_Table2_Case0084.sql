-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例84: 测试分区操作符为SQL函数时的ATTACH PARTITION
-- Step1: 创建分区操作符
CREATE FUNCTION at_test_sql_partop (int4, int4) RETURNS int LANGUAGE SQL
AS $$ SELECT CASE WHEN $1 = $2 THEN 0 WHEN $1 > $2 THEN 1 ELSE -1 END; $$;
/
CREATE OPERATOR CLASS at_test_sql_partop FOR TYPE int4 USING btree AS
    OPERATOR 1 < (int4, int4), OPERATOR 2 <= (int4, int4),
    OPERATOR 3 = (int4, int4), OPERATOR 4 >= (int4, int4),
    OPERATOR 5 > (int4, int4), FUNCTION 1 at_test_sql_partop(int4, int4);
/
-- 预期结果：成功

-- Step2: 创建分区表
CREATE TABLE at_test_sql_partop (a int) PARTITION BY RANGE (a at_test_sql_partop);
CREATE TABLE at_test_sql_partop_1 (a int);
-- 预期结果：成功

-- Step3: 附加分区
ALTER TABLE at_test_sql_partop ATTACH PARTITION at_test_sql_partop_1 FOR VALUES FROM (0) TO (10);
-- 预期结果：成功

-- Step4: 清理测试环境
DROP TABLE at_test_sql_partop;
DROP OPERATOR CLASS at_test_sql_partop USING btree;
DROP FUNCTION at_test_sql_partop;
-- 预期结果：成功




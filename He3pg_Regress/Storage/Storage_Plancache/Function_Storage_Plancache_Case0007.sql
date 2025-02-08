-- @testpoint: Regress, Function, Storage_Plancache
-- @owner: zhongshikang 
-- 创建函数
CREATE FUNCTION cache_test(int) RETURNS int AS $$
DECLARE total int;
BEGIN
    CREATE TEMP TABLE t1(f1 int);
    INSERT INTO t1 VALUES ($1);
    INSERT INTO t1 VALUES (11);
    INSERT INTO t1 VALUES (12);
    INSERT INTO t1 VALUES (13);
    SELECT SUM(f1) INTO total FROM t1;
    DROP TABLE t1;
    RETURN total;
END
$$ LANGUAGE plpgsql;
-- 调用函数
SELECT cache_test(1);
-- 预期：成功执行，返回结果
-- 结果：
--  cache_test
-- ------------
--           37
-- (1 row)
SELECT cache_test(2);
-- 预期：成功执行，返回结果
-- 结果：
--  cache_test
-- ------------
--           38
-- (1 row)
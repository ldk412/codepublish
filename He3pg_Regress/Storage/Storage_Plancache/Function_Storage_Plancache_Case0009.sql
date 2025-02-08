-- @testpoint: Regress, Function, Storage_Plancache
-- @owner: zhongshikang 
-- 创建临时视图
CREATE TEMP VIEW v1 AS SELECT 2 + 2 AS f1;
-- 创建函数
CREATE FUNCTION cache_test_2() RETURNS int AS $$
BEGIN
    RETURN f1 FROM v1;
END
$$ LANGUAGE plpgsql;

-- 调用函数
SELECT cache_test_2();
-- 预期：成功执行，返回结果
-- 结果：
--  cache_test_2
-- --------------
--            4
-- (1 row)

-- 替换视图定义
CREATE OR REPLACE TEMP VIEW v1 AS SELECT 2 + 2 + 4 AS f1;
SELECT cache_test_2();
-- 预期：成功执行，返回更新后的结果
-- 结果：
--  cache_test_2
-- --------------
--            8
-- (1 row)
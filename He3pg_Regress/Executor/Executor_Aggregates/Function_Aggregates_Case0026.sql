-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 开始事务，成功
BEGIN;

-- 创建自定义聚合函数的转换函数 balkifnull，成功
CREATE FUNCTION balkifnull(int8, int4)
RETURNS int8
STRICT
LANGUAGE plpgsql AS $$
BEGIN
    IF $1 IS NULL THEN
       RAISE 'erroneously called with NULL argument';
    END IF;
    RETURN NULL;
END$$;

-- 创建自定义聚合函数 balk，成功
CREATE AGGREGATE balk(int4)
(
    SFUNC = balkifnull(int8, int4),
    STYPE = int8,
    PARALLEL = SAFE,
    INITCOND = '0'
);

-- 测试聚合函数转换函数返回 NULL，预期失败（转换函数返回 NULL）
SELECT balk(hundred) FROM tenk1;

-- 回滚事务，成功
ROLLBACK;
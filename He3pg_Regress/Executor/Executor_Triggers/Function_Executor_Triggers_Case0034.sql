-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 创建触发器并测试（预期成功）
-- 创建日志表
CREATE TABLE log_table (tstamp timestamp default timeofday()::timestamp);

-- 创建主表
CREATE TABLE main_table (a int unique, b int);

-- 定义触发器函数
CREATE FUNCTION trigger_func() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    RAISE NOTICE 'trigger_func(%) called: action = %, when = %, level = %', TG_ARGV[0], TG_OP, TG_WHEN, TG_LEVEL;
    RETURN NULL;
END;
$$;

-- 创建触发器
CREATE TRIGGER after_upd_row_trig
    AFTER UPDATE ON main_table
    FOR EACH ROW
EXECUTE FUNCTION trigger_func('after_upd_row');

-- 插入数据
INSERT INTO main_table DEFAULT VALUES;

-- 检查潜在冲突，预期成功
SELECT a, a + 1 AS new_a
FROM main_table
WHERE b < 30
  AND a + 1 IN (SELECT a FROM main_table);

-- 避免冲突（预期成功）
UPDATE main_table
SET a = a + 1
WHERE b < 30
  AND a + 1 NOT IN (SELECT a FROM main_table);

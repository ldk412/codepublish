-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 创建表并测试触发器（预期成功）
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
CREATE TRIGGER before_ins_stmt_trig
    BEFORE INSERT ON main_table
    FOR EACH STATEMENT
EXECUTE FUNCTION trigger_func('before_ins_stmt');

CREATE TRIGGER after_ins_stmt_trig
    AFTER INSERT ON main_table
    FOR EACH STATEMENT
EXECUTE FUNCTION trigger_func('after_ins_stmt');

-- 插入数据，使用 ON CONFLICT 子句处理冲突（预期成功）
INSERT INTO main_table (a, b) VALUES (1, 10), (2, 20), (3, 30)
ON CONFLICT (a) DO UPDATE SET b = EXCLUDED.b;
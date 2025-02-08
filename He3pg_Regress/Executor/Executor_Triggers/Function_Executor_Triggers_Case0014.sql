-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 创建表并测试触发器返回旧值（预期成功）

-- 创建表
CREATE TABLE trigtest (f1 INT, f2 TEXT);

-- 定义触发器函数
CREATE OR REPLACE FUNCTION trigger_return_old()
    RETURNS TRIGGER AS $$
BEGIN
    -- 对于 INSERT 操作，返回 NULL
    IF TG_OP  = 'INSERT' THEN
        RETURN NULL;
    END IF;

    -- 对于 UPDATE 和 DELETE 操作，返回 OLD
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

-- 创建触发器
CREATE TRIGGER trigger_return_old
    BEFORE INSERT OR DELETE OR UPDATE ON trigtest
    FOR EACH ROW
EXECUTE FUNCTION trigger_return_old();

-- 插入数据
INSERT INTO trigtest VALUES (1, 'foo');

-- 更新数据，触发器返回旧值
UPDATE trigtest SET f2 = f2 || 'bar';

-- 删除数据，触发器返回旧值
DELETE FROM trigtest;
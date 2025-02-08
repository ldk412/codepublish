-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 创建表并测试多个触发器（预期成功）

-- 创建表
CREATE TABLE trigtest (f1 INT, f2 TEXT);

-- 定义触发器函数
CREATE FUNCTION f1_times_10() RETURNS TRIGGER AS
$$
BEGIN
    NEW.f1 := NEW.f1 * 10;
    RETURN NEW;
END
$$ LANGUAGE plpgsql;

-- 创建触发器
CREATE TRIGGER trigger_alpha
    BEFORE INSERT OR UPDATE ON trigtest
    FOR EACH ROW EXECUTE FUNCTION f1_times_10();

-- 插入数据，触发器修改值
INSERT INTO trigtest VALUES (1, 'foo');

-- 更新数据，触发器修改值
UPDATE trigtest SET f2 = f2 || 'bar';

-- 删除数据
DELETE FROM trigtest;
-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例18: 测试布尔值在触发器中的使用。预期结果：成功
--Step 1: 创建一个触发器函数，使用布尔值逻辑
CREATE OR REPLACE FUNCTION test_trigger() RETURNS TRIGGER AS $$
BEGIN
    IF NEW.b THEN
        RETURN NEW;
    ELSE
        RETURN NULL;
    END IF;
END;
$$ LANGUAGE plpgsql;

--Step 2: 创建一个表并添加触发器
CREATE TABLE test_trigger_table (b bool);
CREATE TRIGGER test_trigger_before BEFORE INSERT ON test_trigger_table FOR EACH ROW EXECUTE FUNCTION test_trigger();

--Step 3: 测试触发器的行为
INSERT INTO test_trigger_table (b) VALUES (true);
INSERT INTO test_trigger_table (b) VALUES (false);





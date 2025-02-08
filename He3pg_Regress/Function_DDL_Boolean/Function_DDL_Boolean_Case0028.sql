-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例28: 测试布尔值在事件触发器中的使用。预期结果：成功
--Step 1: 创建一个事件触发器函数，使用布尔值逻辑
CREATE OR REPLACE FUNCTION test_event_trigger() RETURNS EVENT_TRIGGER AS $$
BEGIN
    IF TG_TAG = 'CREATE TABLE' THEN
        RAISE NOTICE 'Table created';
    END IF;
END;
$$ LANGUAGE plpgsql;

--Step 2: 创建一个事件触发器
CREATE EVENT TRIGGER test_event_trigger ON ddl_command_end WHEN TAG IN ('CREATE TABLE') EXECUTE FUNCTION test_event_trigger();

--Step 3: 测试事件触发器的行为
CREATE TABLE test_event_table (b bool);



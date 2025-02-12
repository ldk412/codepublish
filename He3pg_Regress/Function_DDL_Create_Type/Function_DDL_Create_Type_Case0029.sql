-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例29: 测试自定义类型的触发器。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 创建带有触发器的表
DROP TABLE IF EXISTS custom_table CASCADE;
CREATE TABLE custom_table (col custom_type);

--Step3: 创建触发器函数
CREATE FUNCTION custom_trigger() RETURNS TRIGGER AS $$
BEGIN
    NEW.col := (NEW.col).value + 1;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
/
--Step4: 创建触发器
CREATE TRIGGER custom_trigger BEFORE INSERT ON custom_table FOR EACH ROW EXECUTE FUNCTION custom_trigger();
/





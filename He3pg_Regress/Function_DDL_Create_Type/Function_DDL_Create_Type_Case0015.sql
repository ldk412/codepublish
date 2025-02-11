-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例15: 测试自定义类型的继承。预期结果：失败
--Step1: 创建父类型
CREATE TYPE parent_type AS (id INT, name TEXT);

--Step2: 创建继承自父类型的子类型
CREATE TYPE child_type AS (
                              parent_type,
                              age INT
                          ); --不支持

--Step3: 验证继承结构
SELECT * FROM pg_type WHERE typname = 'child_type';




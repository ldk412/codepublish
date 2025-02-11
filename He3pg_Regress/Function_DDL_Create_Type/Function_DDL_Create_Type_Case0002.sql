-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例2: 测试创建带有额外参数的自定义类型。预期结果：成功
--Step1: 创建function

CREATE TYPE city_budget;


CREATE FUNCTION int42_in(cstring)
    RETURNS city_budget AS 'int4in'
    LANGUAGE internal STRICT IMMUTABLE;
/
CREATE FUNCTION int42_out(city_budget)
    RETURNS cstring AS 'int4out'
    LANGUAGE internal STRICT IMMUTABLE;
/
--Step2: 创建自定义类型city_budget
CREATE TYPE city_budget (
                            internallength = 16,
                            input = int42_in,
                            output = int42_out,
                            element = int4,
                            category = 'x',
                            preferred = true
                        );
--Step3: 清理环境
drop function if exists int42_in(cstring) cascade;
drop function if exists int42_out(city_budget) cascade;
drop type  if exists city_budget cascade;





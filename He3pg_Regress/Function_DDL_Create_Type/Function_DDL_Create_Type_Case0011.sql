-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例11: 测试创建自定义类型时的依赖关系。预期结果：成功
--Step1: 创建基础函数
CREATE FUNCTION base_fn_in(cstring) RETURNS base_type AS 'boolin'
    LANGUAGE internal IMMUTABLE STRICT;

CREATE FUNCTION base_fn_out(base_type) RETURNS cstring AS 'boolout'
    LANGUAGE internal IMMUTABLE STRICT;

--Step2: 创建依赖于基础函数的自定义类型

CREATE TYPE base_type(INPUT = base_fn_in, OUTPUT = base_fn_out);

--Step3: 尝试删除基础函数
DROP FUNCTION IF EXISTS base_fn_in(cstring) CASCADE;

DROP FUNCTION IF EXISTS base_fn_out(base_type) CASCADE ;

--Step4: 删除自定义类型
drop type if exists public.base_type cascade;




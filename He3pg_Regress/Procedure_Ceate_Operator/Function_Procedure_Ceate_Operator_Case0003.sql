-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang
-- 创建 numeric_fac 函数
CREATE FUNCTION numeric_fac(int8)
    RETURNS int8 AS $$
SELECT $1;
$$ LANGUAGE SQL IMMUTABLE;
-- 预期结果：成功
-- 创建左一元操作符
CREATE OPERATOR @#@ (
   rightarg = int8,		-- left unary
   procedure = numeric_fac
);
-- 预期结果：成功
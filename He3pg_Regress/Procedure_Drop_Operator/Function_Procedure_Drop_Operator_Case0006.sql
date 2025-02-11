-- @testpoint: Regress, Function, Procedure_Drop_Operator
-- @owner: huangwei
-- 创建操作符 <|，预期成功
CREATE OPERATOR <| (
        PROCEDURE = int8lt,
        LEFTARG = bigint,
        RIGHTARG = bigint
);
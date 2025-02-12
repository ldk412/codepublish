-- @testpoint: Regress, Function, Procedure_Drop_Operator
-- @owner: huangwei
-- 创建操作符 !==，预期成功
CREATE OPERATOR !== (
        PROCEDURE = int8ne,
        LEFTARG = bigint,
        RIGHTARG = bigint,
        NEGATOR = ===,
        COMMUTATOR = !==
);
Function_Create_Am_Case0001.sql-- @testpoint: Regress, Function, Create_Am
-- @owner: zhangtao

-- 创建操作类，成功
CREATE OPERATOR CLASS box_ops DEFAULT
    FOR TYPE box USING gist2 AS
    OPERATOR 1	<<,
    OPERATOR 2	&<,
    OPERATOR 3	&&;

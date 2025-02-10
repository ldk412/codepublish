-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 


-- 删除不存在的操作符，失败
DROP OPERATOR @#@ (int, int);  --fail

-- 删除不存在的操作符，成功
DROP OPERATOR IF EXISTS @#@ (int, int);

-- 创建操作符，成功
CREATE OPERATOR @#@ (
    LEFTARG = int8, RIGHTARG = int8, PROCEDURE = int8xor
);

-- 删除操作符，成功
DROP OPERATOR @#@ (int8, int8);


-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 创建运算符 |@|，预期成功
DROP OPERATOR IF EXISTS |@| (NONE,ANYARRAY);
CREATE OPERATOR |@| (PROCEDURE = unnest, RIGHTARG = ANYARRAY);

-- 使用运算符 |@|，预期成功
SELECT |@|ARRAY[1, 2, 3];
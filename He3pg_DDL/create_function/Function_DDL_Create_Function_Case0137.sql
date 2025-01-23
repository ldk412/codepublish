-- @testpoint:创建函数，指定参数是 INOUT 模式，返回数据类型与出参一致
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS x2_testfun;
-- 创建函数，返回类型与 INOUT 参数 c_int 的类型一致
CREATE FUNCTION x2_testfun (c_int INOUT int) RETURNS int AS $$
BEGIN
    -- 修改 c_int 的值作为结果
    c_int := c_int * 2;
    -- 使用无参数的 RETURN 语句表示函数执行结束
    RETURN;
END;
$$ LANGUAGE plpgsql;
/
-- 调用函数，使用 SELECT 语句调用函数
SELECT x2_testfun(8);


-- 删除函数
DROP FUNCTION x2_testfun;
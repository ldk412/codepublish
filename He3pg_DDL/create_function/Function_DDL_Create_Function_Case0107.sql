-- @testpoint:创建函数，指定参数 AUTHID DEFINER;成功创建
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS v_testfun8(c_int int);
-- 创建函数，使用 SECURITY DEFINER
CREATE FUNCTION v_testfun8 (c_int int) RETURNS int AS $$
BEGIN
    -- 将参数 c_int 的值返回
    RETURN (c_int);
END;
$$ LANGUAGE plpgsql
STRICT
SECURITY DEFINER;
/
-- 调用函数
SELECT v_testfun8(999);


-- 删除函数
DROP FUNCTION v_testfun8;
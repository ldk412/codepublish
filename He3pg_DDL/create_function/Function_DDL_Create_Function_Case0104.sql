-- @testpoint:创建函数指定参数 AUTHID CURRENT_USER,合理报错
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS v_testfun5(c_int int);
-- 创建函数，使用 AUTHID CURRENT_USER
CREATE FUNCTION v_testfun5 (c_int int) RETURNS int AS $$
BEGIN
    -- 将参数 c_int 的值返回
    RETURN (c_int);
END;
$$ LANGUAGE plpgsql
STRICT
SECURITY DEFINER
AUTHID CURRENT_USER;


-- 调用函数
SELECT v_testfun5(100);


-- 删除函数
DROP FUNCTION v_testfun5;
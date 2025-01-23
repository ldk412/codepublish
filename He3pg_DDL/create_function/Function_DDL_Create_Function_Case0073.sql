-- @testpoint:创建函数给参数指定默认值，使用:=;成功创建
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS w_testfun5;
-- 创建函数，为参数 c_int 指定默认值为 0
CREATE FUNCTION w_testfun5 (c_int int = 0) RETURNS int AS $$
BEGIN
    -- 将参数 c_int 的值返回
    RETURN (c_int);
END;
$$ LANGUAGE plpgsql;


-- 调用函数，给参数不传值，使用默认值
SELECT w_testfun5();


-- 调用函数，给参数传值，使用新值
SELECT w_testfun5(999);


-- 删除函数
DROP FUNCTION w_testfun5;
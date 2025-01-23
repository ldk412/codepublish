-- @testpoint: 创建函数，使用正确的方式给参数取默认值;成功创建
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS x_testfun1;
-- 创建函数，为参数 c_int 指定一个默认值，这里使用 2020 作为默认值
CREATE FUNCTION x_testfun1 (c_int int DEFAULT 2020) RETURNS int AS $$
BEGIN
    -- 将参数 c_int 的值返回
    RETURN (c_int);
END;
$$ LANGUAGE plpgsql;


-- 调用函数，使用默认值
SELECT x_testfun1();


-- 删除函数
DROP FUNCTION x_testfun1;
-- @testpoint: 创建函数指定参数数据类型是字符类型，不带精度;成功创建
-- @owner: lvweijie
-- 删除可能存在的同名函数
DROP FUNCTION IF EXISTS y_testfun3;
-- 创建函数
CREATE FUNCTION y_testfun3 (c_VARCHAR VARCHAR, c_NVARCHAR TEXT, c_CLOB TEXT, c_TEXT TEXT) RETURNS VARCHAR AS $$
BEGIN
    -- 使用 CONCAT 函数将多个字符串拼接在一起
    RETURN CONCAT(c_VARCHAR, c_NVARCHAR, c_CLOB, c_TEXT);
END;
$$ LANGUAGE plpgsql;


-- 调用函数
SELECT y_testfun3('abc', 'hello world', 'beautiful', 'what');


-- 删除函数
DROP FUNCTION y_testfun3;


-- 创建函数指定参数数据类型是字符类型，带精度(根据开发者指南描述不进行精度检测)
-- 删除可能存在的同名函数
DROP FUNCTION IF EXISTS y_testfun4;
-- 创建函数
CREATE FUNCTION y_testfun4 (c_VARCHAR VARCHAR(10), c_NVARCHAR VARCHAR(10)) RETURNS VARCHAR AS $$
BEGIN
    -- 使用 CONCAT 函数将多个字符串拼接在一起
    RETURN CONCAT(c_VARCHAR, c_NVARCHAR);
END;
$$ LANGUAGE plpgsql;


-- 调用函数
SELECT y_testfun4('abc', 'hello world');


-- 删除函数
DROP FUNCTION y_testfun4;
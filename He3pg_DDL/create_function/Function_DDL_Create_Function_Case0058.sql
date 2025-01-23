-- @testpoint: 创建函数时参数或返回值带有精度，不进行精度检测;成功创建
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS h_testfun6 (c_NUMERIC NUMERIC, c_DECIMAL DECIMAL, c_NUMBER NUMERIC);
-- 创建函数
CREATE FUNCTION h_testfun6 (c_NUMERIC NUMERIC, c_DECIMAL DECIMAL, c_NUMBER NUMERIC) RETURNS NUMERIC AS $$
BEGIN
    -- 将输入的三个参数相加
    RETURN c_NUMERIC + c_DECIMAL + c_NUMBER;
END;
$$ LANGUAGE plpgsql;


-- 查询 pg_proc 表中函数的信息
SELECT proname, proallargtypes FROM pg_proc WHERE proname = 'h_testfun6';


-- 调用函数进行求和操作，不进行精度检测
SELECT h_testfun6(123456.12354, 123456.122331, 123456.12354);


-- 删除函数
DROP FUNCTION h_testfun6;
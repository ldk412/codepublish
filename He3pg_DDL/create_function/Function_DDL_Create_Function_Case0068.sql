-- @testpoint: 创建函数指定参数数据类型是日期时间型;成功创建
-- @owner: lvweijie
-- 删除可能存在的同名函数
DROP FUNCTION IF EXISTS y_testfun8;
-- 创建函数
CREATE OR REPLACE FUNCTION y_testfun8 (c_timestamp TIMESTAMP) RETURNS DATE AS $$
BEGIN
    -- 检查秒数是否大于等于 30 秒，若是则进位
    IF EXTRACT(SECOND FROM c_timestamp) >= 30 THEN
        RETURN c_timestamp + INTERVAL '1 MINUTE';
    ELSE
        RETURN DATE_TRUNC('minute', c_timestamp);
    END IF;
END;
$$ LANGUAGE plpgsql;


-- 精确到分钟，秒位大于等于 30 秒进一位
SELECT y_testfun8('2003-04-12 23:59:31');


-- 精确到分钟，秒位大于等于 30 秒进一位
SELECT y_testfun8('2003-04-12 23:59:30');


-- 精确到分钟，秒位小于 30 秒，不进，秒数按 0 计算
SELECT y_testfun8('2003-04-12 23:59:29');


-- 精确到分钟，秒位大于等于 30 秒进一位
SELECT y_testfun8('2003-04-12 23:59:60');


-- 删除函数
DROP FUNCTION y_testfun8;


-- 创建函数指定参数数据类型是 date
-- 删除可能存在的同名函数
DROP FUNCTION IF EXISTS y_testfun9;
-- 创建函数
CREATE FUNCTION y_testfun9 (c_date DATE) RETURNS DATE AS $$
BEGIN
    RETURN c_date;
END;
$$ LANGUAGE plpgsql;


-- 调用函数
SELECT y_testfun9('2020-08-10');


-- 删除函数
DROP FUNCTION y_testfun9;
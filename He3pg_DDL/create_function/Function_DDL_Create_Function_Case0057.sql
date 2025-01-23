-- @testpoint: 创建函数指定参数的数据类型，遍历整数类型，超过 TINYINT 上限 255，合理报错
-- @owner: lvweijie
DROP FUNCTION IF EXISTS k_testfun9 (c_TINYINT SMALLINT, c_SMALLINT SMALLINT, c_INTEGER INTEGER, c_BINARY_INTEGER INTEGER, c_BIGINT BIGINT);
CREATE FUNCTION k_testfun9 (c_TINYINT SMALLINT, c_SMALLINT SMALLINT, c_INTEGER INTEGER, c_BINARY_INTEGER INTEGER, c_BIGINT BIGINT) RETURNS INTEGER AS $$
BEGIN
    -- 检查 c_TINYINT 是否超过范围
    IF c_TINYINT > 32767 OR c_TINYINT < -32768 THEN
        RAISE EXCEPTION 'c_TINYINT value % is out of SMALLINT range (-32768 to 32767)', c_TINYINT;
    END IF;
    RETURN c_TINYINT + c_SMALLINT + c_INTEGER + c_BINARY_INTEGER + c_BIGINT;
END;
$$ LANGUAGE plpgsql;


-- proallargtypes 字段是空
SELECT proname, proallargtypes FROM pg_proc WHERE proname = 'k_testfun9';


-- 超过 TINYINT 上限 255，合理报错
SELECT k_testfun9(100, 100, 10, 10, 36);


DROP FUNCTION k_testfun9;
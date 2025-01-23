-- @testpoint: 创建函数指定参数数据类型是布尔类型;成功创建
-- @owner: lvweijie
drop FUNCTION if EXISTS z_testfun1;
CREATE FUNCTION z_testfun1 (c_BOOLEAN  BOOLEAN) RETURNS BOOLEAN  AS $$
        BEGIN
                RETURN c_BOOLEAN;
        END;
$$ LANGUAGE plpgsql;
/
--调用函数，boolean值为真(传入非有效取值，也可以调用并且是真)
SELECT z_testfun1('y');
SELECT z_testfun1('true');
SELECT z_testfun1('TRUE');
SELECT z_testfun1('t');
SELECT z_testfun1('YES');

--调用函数，boolean值为假
SELECT z_testfun1('FALSE');
SELECT z_testfun1('false');
SELECT z_testfun1('n');
SELECT z_testfun1('no');
SELECT z_testfun1(null);

drop FUNCTION z_testfun1;
-- @owner: liangxiaohai
-- @testpoint: declare声明动态游标，定义游标类型，类型名为无效值，合理报错

--前置条件
DROP TABLE IF EXISTS cur_test_68;
CREATE TABLE cur_test_68 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_68 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 以特殊字符开头
DROP PROCEDURE IF EXISTS cursor_ftest_68_01;
CREATE OR REPLACE PROCEDURE cursor_ftest_68_01()
AS $$
DECLARE
    @C1 REFCURSOR;  
    sql_str VARCHAR(100);
BEGIN
    sql_str := 'SELECT c_name FROM cur_test_68 WHERE c_id = 6';
    OPEN @C1 FOR sql_str;  
    CLOSE @C1;
END;
$$ LANGUAGE plpgsql;

-- 以数字开头
DROP PROCEDURE IF EXISTS cursor_ftest_68_02;
CREATE OR REPLACE PROCEDURE cursor_ftest_68_02()
AS $$
DECLARE
    1c REFCURSOR;  
    sql_str VARCHAR(100);
BEGIN
    sql_str := 'SELECT c_name FROM cur_test_68 WHERE c_id = 6';
    OPEN 1c FOR sql_str;  
    CLOSE 1c;
END;
$$ LANGUAGE plpgsql;

DROP TABLE cur_test_68;
DROP PROCEDURE cursor_ftest_68_01;
DROP PROCEDURE cursor_ftest_68_02;

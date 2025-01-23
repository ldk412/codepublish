--  @owner: liangxiaohai
--  @testpoint:declare声明动态游标，定义游标类型，类型名为有效值；

--前置条件
DROP TABLE IF EXISTS cur_test_67;
CREATE TABLE cur_test_67 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_67 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

--以字母开头
DROP PROCEDURE IF EXISTS cursor_ftest_67_01;
CREATE OR REPLACE PROCEDURE cursor_ftest_67_01()
AS $$
DECLARE
    C1 REFCURSOR;
    sql_str VARCHAR(100);
BEGIN
    sql_str := 'SELECT c_name FROM cur_test_67 WHERE c_id = 6';
    OPEN C1 FOR EXECUTE sql_str;
    CLOSE C1;
END;
$$ LANGUAGE plpgsql;

--以下划线开头
DROP PROCEDURE IF EXISTS cursor_ftest_67_02;
CREATE OR REPLACE PROCEDURE cursor_ftest_67_02()
AS $$
DECLARE
    _c1 REFCURSOR;
    sql_str VARCHAR(100);
BEGIN
    sql_str := 'SELECT c_name FROM cur_test_67 WHERE c_id = 6';
    OPEN _c1 FOR EXECUTE sql_str;
END;
$$ LANGUAGE plpgsql;

--字母数字下划线混合
DROP PROCEDURE IF EXISTS cursor_ftest_67_03;
CREATE OR REPLACE PROCEDURE cursor_ftest_67_03()
AS $$
DECLARE
    c1 REFCURSOR;
    sql_str VARCHAR(100);
BEGIN
    sql_str := 'SELECT c_name FROM cur_test_67 WHERE c_id = 6';
    OPEN c1 FOR EXECUTE sql_str;
END;
$$ LANGUAGE plpgsql;

DROP TABLE cur_test_67;
DROP PROCEDURE cursor_ftest_67_01;
DROP PROCEDURE cursor_ftest_67_02;
DROP PROCEDURE cursor_ftest_67_03;


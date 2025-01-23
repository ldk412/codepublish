--  @owner: liangxiaohai
--  @testpoint:declare声明游标，定义游标类型，类型名为有效值；


--前置条件
DROP TABLE IF EXISTS cur_test_65;
CREATE TABLE cur_test_65 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_65 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

--以字母开头
DROP FUNCTION IF EXISTS cursor_ftest_65_01;
CREATE OR REPLACE FUNCTION cursor_ftest_65_01()
RETURNS REFCURSOR
AS $$
DECLARE
    ref_cursor REFCURSOR;
BEGIN
    OPEN ref_cursor FOR SELECT c_name FROM cur_test_65 WHERE c_id = 6;
    RETURN ref_cursor;
END;
$$ LANGUAGE plpgsql;

--以下划线开头
DROP FUNCTION IF EXISTS cursor_ftest_65_02;
CREATE OR REPLACE FUNCTION cursor_ftest_65_02()
RETURNS REFCURSOR
AS $$
DECLARE
    _refcurs REFCURSOR;
BEGIN
    OPEN _refcurs FOR SELECT c_name FROM cur_test_65 WHERE c_id = 6;
    RETURN _refcurs;
END;
$$ LANGUAGE plpgsql;

DROP TABLE cur_test_65;
DROP FUNCTION cursor_ftest_65_01;
DROP FUNCTION cursor_ftest_65_02;


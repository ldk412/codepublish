--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，定义游标类型，类型名为无效值，合理报错(不支持cursor定义类型)；

--前置条件
DROP TABLE IF EXISTS cur_test_64;
CREATE TABLE cur_test_64 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_64 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

--以特殊字符开头
DROP FUNCTION IF EXISTS cursor_ftest_64_01;
CREATE OR REPLACE FUNCTION cursor_ftest_64_01()
RETURNS REFCURSOR
AS $$
DECLARE
    #refcur REFCURSOR;
BEGIN
    OPEN #refcur FOR SELECT c_name FROM cur_test_64 WHERE c_id = 6;
    RETURN #refcur;
END;
$$ LANGUAGE plpgsql;

--以数字开头
DROP FUNCTION IF EXISTS cursor_ftest_64_02;
CREATE OR REPLACE FUNCTION cursor_ftest_64_02()
RETURNS REFCURSOR
AS $$
DECLARE
    1refcur REFCURSOR;
BEGIN
    OPEN 1refcur FOR SELECT c_name FROM cur_test_64 WHERE c_id = 6;
    RETURN 1refcur;
END;
$$ LANGUAGE plpgsql;

DROP TABLE cur_test_64;



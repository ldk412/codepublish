--  @owner: liangxiaohai
--  @testpoint:declare声明游标，定义游标类型

--前置条件
--前置条件
DROP TABLE IF EXISTS cur_test_66;
CREATE TABLE cur_test_66 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_66 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

--以特殊字符开头
DROP FUNCTION IF EXISTS cursor_ftest_66_01;
CREATE OR REPLACE FUNCTION cursor_ftest_66_01()
RETURNS REFCURSOR
AS $$
DECLARE
    "#refcur" REFCURSOR;  
BEGIN
    OPEN "#refcur" FOR SELECT c_name FROM cur_test_66 WHERE c_id = 6;
    RETURN "#refcur";
END;
$$ LANGUAGE plpgsql;

--以数字开头
DROP FUNCTION IF EXISTS cursor_ftest_66_02;
CREATE OR REPLACE FUNCTION cursor_ftest_66_02()
RETURNS REFCURSOR
AS $$
DECLARE
    "1refcurs" REFCURSOR;  
BEGIN
    OPEN "1refcurs" FOR SELECT c_name FROM cur_test_66 WHERE c_id = 6;
    RETURN "1refcurs";
END;
$$ LANGUAGE plpgsql;

DROP TABLE cur_test_66;



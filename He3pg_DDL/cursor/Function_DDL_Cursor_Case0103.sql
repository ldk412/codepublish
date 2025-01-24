--  @owner: liangxiaohai
--  @testpoint:结合存储过程，定义动态游标，打开动态游标，结合using动态指定命令；

-- 前置条件
DROP TABLE IF EXISTS cur_test_103;
CREATE TABLE cur_test_103 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_103 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，定义动态游标，结合using动态指定子句
DROP PROCEDURE IF EXISTS cursor_ftest_103;
CREATE OR REPLACE PROCEDURE cursor_ftest_103()
LANGUAGE plpgsql
AS $$
DECLARE
    c103 REFCURSOR;
    sql_str TEXT;
BEGIN
    sql_str := 'SELECT c_name FROM cur_test_103 WHERE c_id <= $1';
    OPEN c103 FOR EXECUTE sql_str USING 5;
    CLOSE c103;
END;
$$;

CALL cursor_ftest_103();

DROP TABLE cur_test_103;
DROP PROCEDURE cursor_ftest_103;
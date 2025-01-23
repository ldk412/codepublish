--  @owner: liangxiaohai
--  @testpoint:结合存储过程，定义同名游标，打开动态游标,合理报错；

-- 前置条件
DROP TABLE IF EXISTS cur_test_100;
CREATE TABLE cur_test_100 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_100 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，定义同名动态游标
DROP PROCEDURE IF EXISTS cursor_ftest_100;
CREATE OR REPLACE PROCEDURE cursor_ftest_100()
LANGUAGE plpgsql
AS $$
DECLARE
    -- 定义同名游标，会引发语法错误
    c100 REFCURSOR;
    c100 REFCURSOR;
    sql_str1 TEXT;
    sql_str2 TEXT;
BEGIN
    sql_str1 := 'SELECT c_name FROM cur_test_100 WHERE c_id <= 5';
    sql_str2 := 'SELECT c_city FROM cur_test_100 WHERE c_num <= 100';
    OPEN c100 FOR EXECUTE sql_str1;
    CLOSE c100;
    OPEN c100 FOR EXECUTE sql_str2;
    CLOSE c100;
END;
$$;

CALL cursor_ftest_100();

-- 清理操作
DROP TABLE cur_test_100;
DROP PROCEDURE IF EXISTS cursor_ftest_100;
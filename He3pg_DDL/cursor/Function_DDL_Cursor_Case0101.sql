-- @owner: liangxiaohai
-- @testpoint: 结合存储过程，定义不同名游标，打开动态游标；

-- 前置条件
DROP TABLE IF EXISTS cur_test_101;
CREATE TABLE cur_test_101 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_101 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，定义不同名动态游标
DROP PROCEDURE IF EXISTS cursor_ftest_101;
CREATE OR REPLACE PROCEDURE cursor_ftest_101()
LANGUAGE plpgsql
AS $$
DECLARE
    c101_1 REFCURSOR;
    c101_2 REFCURSOR;
    sql_str1 TEXT;
    sql_str2 TEXT;
BEGIN
    sql_str1 := 'SELECT c_name FROM cur_test_101 WHERE c_id <= 5;';
    sql_str2 := 'SELECT c_city FROM cur_test_101 WHERE c_num <= 100;';
    
    -- 打开游标
    OPEN c101_1 FOR EXECUTE sql_str1;
    CLOSE c101_1;
    
    OPEN c101_2 FOR EXECUTE sql_str2;
    CLOSE c101_2;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_101();

-- 清理环境
DROP TABLE cur_test_101;
DROP PROCEDURE cursor_ftest_101;
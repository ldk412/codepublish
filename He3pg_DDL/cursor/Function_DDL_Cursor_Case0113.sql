--  @owner: liangxiaohai
-- @testpoint: 结合存储过程，显式游标，定义动态游标，提取游标到不匹配的变量类型，合理报错；

-- 前置条件
DROP TABLE IF EXISTS cur_test_113;
CREATE TABLE cur_test_113 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_113 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标的使用，提取游标到不匹配的变量类型；
DROP PROCEDURE IF EXISTS cursor_ftest_113;
CREATE OR REPLACE PROCEDURE cursor_ftest_113()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_city INT; 
    c113 REFCURSOR; 
    sql_str TEXT;
BEGIN
    sql_str := 'SELECT c_city FROM cur_test_113 WHERE c_id >= 5';
    OPEN c113 FOR EXECUTE sql_str; 
    FETCH c113 INTO fet_city; 
    RAISE INFO 'fetch results:%', fet_city;
    CLOSE c113; 
END;
$$;

-- 调用存储过程
CALL cursor_ftest_113();

-- 清理环境
DROP TABLE cur_test_113;
DROP PROCEDURE cursor_ftest_113;
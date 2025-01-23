--  @owner: liangxiaohai
--  @testpoint:结合存储过程，定义不同名游标，打开静态游标；

-- 前置条件
DROP TABLE IF EXISTS cur_test_99;
CREATE TABLE cur_test_99 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_99 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，定义不同名静态游标
DROP PROCEDURE IF EXISTS cursor_ftest_99;
CREATE OR REPLACE PROCEDURE cursor_ftest_99()
AS $$
DECLARE
    c99_1 CURSOR FOR SELECT c_name FROM cur_test_99 WHERE c_id <= 5;
    c99_2 CURSOR FOR SELECT c_city FROM cur_test_99 WHERE c_num <= 100;
BEGIN
    OPEN c99_1;
    CLOSE c99_1;
    OPEN c99_2;
    CLOSE c99_2;
END;
$$ LANGUAGE plpgsql;

-- 调用存储过程
CALL cursor_ftest_99();

-- 清理
DROP TABLE cur_test_99;
DROP PROCEDURE cursor_ftest_99;


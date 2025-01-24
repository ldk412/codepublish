--  @owner: liangxiaohai
--  @testpoint:结合存储过程，定义动态游标，打开动态游标，结合select查询子句命令；

-- 前置条件
DROP TABLE IF EXISTS cur_test_102;
CREATE TABLE cur_test_102 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_102 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，定义动态游标，结合 SELECT 查询子句
DROP PROCEDURE IF EXISTS cursor_ftest_102;
CREATE OR REPLACE PROCEDURE cursor_ftest_102()
LANGUAGE plpgsql
AS $$
DECLARE
    c102 REFCURSOR;
BEGIN
    OPEN c102 FOR SELECT c_name FROM cur_test_102 WHERE c_id <= 5;
    CLOSE c102;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_102();

-- 清理环境
DROP TABLE cur_test_102;
DROP PROCEDURE cursor_ftest_102;
--  @owner: liangxiaohai
-- @testpoint: while loop循环使用游标,结合存储过程,隐式游标；

-- 前置条件
DROP TABLE IF EXISTS cur_test_185;
CREATE TABLE cur_test_185 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_185 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，使用隐式游标进行 WHILE 循环操作
DROP PROCEDURE IF EXISTS cursor_ftest_185;
CREATE OR REPLACE PROCEDURE cursor_ftest_185()
AS $$
DECLARE
    name VARCHAR(20);
    int_number INT;
BEGIN
    -- 使用隐式游标
    FOR name, int_number IN SELECT c_name, c_num FROM cur_test_185 WHERE c_id <= 5 LOOP
        RAISE INFO 'output: %, %', name, int_number;
    END LOOP;
END;
$$ LANGUAGE plpgsql;

-- 调用存储过程
CALL cursor_ftest_185();

-- 查询结果
SELECT * FROM cur_test_185;

-- 清理环境
DROP TABLE cur_test_185;
DROP PROCEDURE IF EXISTS cursor_ftest_185;

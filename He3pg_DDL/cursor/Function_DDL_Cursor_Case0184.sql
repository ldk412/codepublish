--  @owner: liangxiaohai
-- @testpoint: while loop循环使用游标,结合存储过程,显式游标；

-- 前置条件
DROP TABLE IF EXISTS cur_test_184;
CREATE TABLE cur_test_184 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_184 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，使用显式游标进行 WHILE 循环操作
DROP PROCEDURE IF EXISTS cursor_ftest_184;
CREATE OR REPLACE PROCEDURE cursor_ftest_184()
AS $$
DECLARE
    cursor_184 CURSOR FOR SELECT c_id FROM cur_test_184 WHERE c_num < 60;
    cursor_record RECORD;
BEGIN
    OPEN cursor_184;
    FETCH cursor_184 INTO cursor_record;
    WHILE FOUND LOOP
        UPDATE cur_test_184 SET c_name = 'HAHA' WHERE c_id = cursor_record.c_id;
        FETCH cursor_184 INTO cursor_record;
    END LOOP;
    CLOSE cursor_184;
END;
$$ LANGUAGE plpgsql;

-- 调用存储过程
CALL cursor_ftest_184();

-- 查询结果
SELECT * FROM cur_test_184;

-- 清理环境
DROP TABLE cur_test_184;
DROP PROCEDURE IF EXISTS cursor_ftest_184;


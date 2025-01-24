--  @owner: liangxiaohai
--  @testpoint:loop循环使用游标,不结合存储过程；

-- 前置条件
DROP TABLE IF EXISTS cur_test_180;
CREATE TABLE cur_test_180 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_180 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 使用 DO 块实现循环操作
DO $$
DECLARE
    cursor_180 RECORD;
BEGIN
    FOR cursor_180 IN (SELECT c_id FROM cur_test_180 WHERE c_num < 60) LOOP
        UPDATE cur_test_180 SET c_name = 'HAHA' WHERE c_id = cursor_180.c_id;
    END LOOP;
END $$;

-- 查询结果
SELECT * FROM cur_test_180;

-- 清理环境
DROP TABLE cur_test_180;

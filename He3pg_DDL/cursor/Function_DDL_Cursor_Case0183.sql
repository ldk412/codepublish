--  @owner: liangxiaohai
--  @testpoint:while loop循环使用游标,不结合存储过程；

-- 前置条件
DROP TABLE IF EXISTS cur_test_183;
CREATE TABLE cur_test_183 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_183 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 使用 DO 块实现 WHILE 循环
DO $$
DECLARE
    cursor_183 INT := 1;
    max_c_id INT;
BEGIN
    -- 获取目标 c_id 的值
    SELECT c_id INTO max_c_id FROM cur_test_183 WHERE c_num = 59;

    -- WHILE 循环
    WHILE cursor_183 < max_c_id LOOP
        UPDATE cur_test_183 SET c_name = 'HAHA' WHERE c_id = cursor_183;
        cursor_183 := cursor_183 + 1;
    END LOOP;
END $$;

-- 查询结果
SELECT * FROM cur_test_183;

-- 清理环境
DROP TABLE cur_test_183;

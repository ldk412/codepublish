--  @owner: liangxiaohai
-- @testpoint: 创建列存表，开启事务声明游标；

-- 前置条件
DROP TABLE IF EXISTS cur_test_187;
CREATE TABLE cur_test_187 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_187 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 开启事务，声明游标，游标在初始位置，尝试 backward 提取上一行数据
START TRANSACTION;
DECLARE cursor_187_1 CURSOR FOR SELECT * FROM cur_test_187 ORDER BY 1;
FETCH BACKWARD FROM cursor_187_1; 
CLOSE cursor_187_1;
COMMIT;

-- 开启事务，声明游标，移动游标到任意位置，尝试 backward 提取上一行数据
START TRANSACTION;
DECLARE cursor_187_2 CURSOR FOR SELECT * FROM cur_test_187 ORDER BY 1;
MOVE 3 FROM cursor_187_2; -- 移动到第3行
FETCH BACKWARD FROM cursor_187_2; -- 提取上一行数据（第2行）
CLOSE cursor_187_2;
COMMIT;

DROP TABLE cur_test_187;

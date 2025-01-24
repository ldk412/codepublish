--  @owner: liangxiaohai
-- @testpoint: 创建列存表，开启事务声明游标；

-- 前置条件
DROP TABLE IF EXISTS cur_test_188;
CREATE TABLE cur_test_188 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_188 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 开启事务，声明游标，游标在初始位置，prior提取上一行数据
START TRANSACTION;
DECLARE cursor_188_1 CURSOR FOR SELECT * FROM cur_test_188 ORDER BY 1;
FETCH PRIOR FROM cursor_188_1; 
CLOSE cursor_188_1;
COMMIT;

-- 开启事务，声明游标，移动游标到任意位置，prior提取上一行数据
START TRANSACTION;
DECLARE cursor_188_2 CURSOR FOR SELECT * FROM cur_test_188 ORDER BY 1;
MOVE 3 FROM cursor_188_2; -- 移动到第3行
FETCH PRIOR FROM cursor_188_2; -- 提取上一行数据（第2行）
CLOSE cursor_188_2;
COMMIT;

DROP TABLE cur_test_188;

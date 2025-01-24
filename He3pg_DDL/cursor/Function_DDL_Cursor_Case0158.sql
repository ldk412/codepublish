--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，参数为backward，默认从当前关联位置开始，将游标移动到上一行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_158;
CREATE TABLE cur_test_158 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_158 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，移动游标到上一行（移动0行），提取下一行数据
BEGIN TRANSACTION;
DECLARE cursor158_1 CURSOR FOR SELECT * FROM cur_test_158 ORDER BY 1;
MOVE BACKWARD 1 FROM cursor158_1;
FETCH FROM cursor158_1;
CLOSE cursor158_1;
COMMIT;

-- 移动游标到任意位置，再移动游标到上一行，提取下一行数据
BEGIN TRANSACTION;
DECLARE cursor158_2 CURSOR FOR SELECT * FROM cur_test_158 ORDER BY 1;
MOVE 3 FROM cursor158_2;
MOVE BACKWARD 1 FROM cursor158_2;
FETCH FROM cursor158_2;
CLOSE cursor158_2;
COMMIT;

DROP TABLE cur_test_158;

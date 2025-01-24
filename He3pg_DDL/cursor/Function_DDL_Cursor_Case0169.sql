--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，参数为backward count(count<=0)，从当前关联位置开始，移动游标到前边的abs(count)行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_169;
CREATE TABLE cur_test_169 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_169 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，移动游标到后边的第abs(count)行（count<0），提取下一行数据
START TRANSACTION;
DECLARE cursor169_1 CURSOR FOR SELECT * FROM cur_test_169 ORDER BY 1;
MOVE FORWARD 2 IN cursor169_1; 
FETCH FROM cursor169_1;
CLOSE cursor169_1;
COMMIT;

-- 游标在任意位置，移动游标到后边的第abs(count)行（count<0），提取下一行数据
START TRANSACTION;
DECLARE cursor169_2 CURSOR FOR SELECT * FROM cur_test_169 ORDER BY 1;
MOVE 3 IN cursor169_2; 
MOVE FORWARD 2 IN cursor169_2; 
FETCH FROM cursor169_2;
CLOSE cursor169_2;
COMMIT;

-- 初始位置，移动游标到后边的第abs(count)行（count=0），提取当前行数据
START TRANSACTION;
DECLARE cursor169_3 CURSOR FOR SELECT * FROM cur_test_169 ORDER BY 1;
MOVE FORWARD 0 IN cursor169_3; 
FETCH FROM cursor169_3;
CLOSE cursor169_3;
COMMIT;

DROP TABLE cur_test_169;

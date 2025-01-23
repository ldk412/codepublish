--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为forward count(count<=0)，从当前关联位置开始，抓取前面的abs(count)行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_84;
CREATE TABLE cur_test_84 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_84 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置,count<0,抓取前边的abs(count)行
START TRANSACTION;
DECLARE cursor84_1 CURSOR FOR SELECT * FROM cur_test_84 ORDER BY c_id;
FETCH FORWARD -1 FROM cursor84_1;
FETCH FORWARD 0 FROM cursor84_1;
CLOSE cursor84_1;
COMMIT;

-- 游标move到任意位置，count<0,抓取前边的abs(count)行
START TRANSACTION;
DECLARE cursor84_2 CURSOR FOR SELECT * FROM cur_test_84 ORDER BY c_id;
MOVE FORWARD 3 IN cursor84_2;
FETCH FORWARD -2 FROM cursor84_2;
FETCH FORWARD 0 FROM cursor84_2;
CLOSE cursor84_2;
COMMIT;

DROP TABLE cur_test_84;
--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，参数为last，默认从当前关联位置开始，将游标移动到查询的最后一行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_160;
CREATE TABLE cur_test_160 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_160 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，移动游标到查询的最后一行，提取下一行数据
START TRANSACTION;
DECLARE cursor160_1 CURSOR FOR SELECT * FROM cur_test_160 ORDER BY c_id;
MOVE LAST IN cursor160_1;
FETCH FROM cursor160_1;
CLOSE cursor160_1;
COMMIT;

-- 移动游标到任意位置，再移动游标到查询的最后一行，提取上一行数据
START TRANSACTION;
DECLARE cursor160_2 CURSOR FOR SELECT * FROM cur_test_160 ORDER BY c_id;
MOVE FORWARD 3 IN cursor160_2;
MOVE LAST IN cursor160_2;
FETCH PRIOR FROM cursor160_2;
CLOSE cursor160_2;
COMMIT;

DROP TABLE cur_test_160;

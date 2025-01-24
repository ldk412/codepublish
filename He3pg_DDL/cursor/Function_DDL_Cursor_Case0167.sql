--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，参数为forward all，从当前关联位置开始，移动游标到最后的行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_167;
CREATE TABLE cur_test_167 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_167 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，移动游标到查询中的最后一行，提取上一行数据
START TRANSACTION;
DECLARE cursor167_1 CURSOR FOR SELECT * FROM cur_test_167 ORDER BY 1;
MOVE FORWARD ALL FROM cursor167_1;
FETCH PRIOR FROM cursor167_1;
CLOSE cursor167_1;
COMMIT;

-- 游标在任意位置，移动游标到查询中的最后一行，提取上一行数据
START TRANSACTION;
DECLARE cursor167_2 CURSOR FOR SELECT * FROM cur_test_167 ORDER BY 1;
MOVE 2 FROM cursor167_2;
MOVE FORWARD ALL FROM cursor167_2;
FETCH PRIOR FROM cursor167_2;
CLOSE cursor167_2;
COMMIT;

DROP TABLE cur_test_167;

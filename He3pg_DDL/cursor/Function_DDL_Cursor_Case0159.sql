--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，参数为first，默认从当前关联位置开始，将游标移动到查询的第一行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_159;
CREATE TABLE cur_test_159 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_159 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，移动游标到查询的第一行，提取下一行数据
BEGIN TRANSACTION;
DECLARE cursor159_1 CURSOR FOR SELECT * FROM cur_test_159 ORDER BY 1;
MOVE ABSOLUTE 1 FROM cursor159_1;
FETCH FROM cursor159_1;
CLOSE cursor159_1;
COMMIT;

-- 移动游标到任意位置，再移动游标到查询的第一行，提取下一行数据
BEGIN TRANSACTION;
DECLARE cursor159_2 CURSOR FOR SELECT * FROM cur_test_159 ORDER BY 1;
MOVE 3 FROM cursor159_2;
MOVE ABSOLUTE 1 FROM cursor159_2;
FETCH FROM cursor159_2;
CLOSE cursor159_2;
COMMIT;

DROP TABLE cur_test_159;

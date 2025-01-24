--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，参数为relative count，从当前关联位置开始，移动游标到随后或前面的第count行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_165;
CREATE TABLE cur_test_165 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_165 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，移动游标到查询中的第count行，count<0，提取下一行数据
START TRANSACTION;
DECLARE cursor165_1 CURSOR FOR SELECT * FROM cur_test_165 ORDER BY 1;
MOVE RELATIVE -2 IN cursor165_1; 
FETCH FROM cursor165_1; 
CLOSE cursor165_1;
COMMIT;

-- 游标在任意位置，移动游标到查询中的count行，count<0，提取下一行数据
START TRANSACTION;
DECLARE cursor165_2 CURSOR FOR SELECT * FROM cur_test_165 ORDER BY 1;
MOVE 2 IN cursor165_2; 
MOVE RELATIVE -1 IN cursor165_2; 
FETCH FROM cursor165_2; 
CLOSE cursor165_2;
COMMIT;

-- 初始位置，移动游标到查询中的第count行，count=0，重复提取当前行数据
START TRANSACTION;
DECLARE cursor165_3 CURSOR FOR SELECT * FROM cur_test_165 ORDER BY 1;
MOVE RELATIVE 0 IN cursor165_3; 
FETCH FROM cursor165_3; 
CLOSE cursor165_3;
COMMIT;

DROP TABLE cur_test_165;

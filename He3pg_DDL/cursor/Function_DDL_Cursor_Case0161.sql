--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，参数为absolute count，将游标移动到查询中的count行,count>0；

-- 前置条件
DROP TABLE IF EXISTS cur_test_161;
CREATE TABLE cur_test_161 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_161 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，移动游标到查询中的第3行，提取下一行数据
START TRANSACTION;
DECLARE cursor161_1 CURSOR FOR SELECT * FROM cur_test_161 ORDER BY 1;
MOVE ABSOLUTE 3 IN cursor161_1;
FETCH FROM cursor161_1;
CLOSE cursor161_1;
COMMIT;

-- 移动游标到任意位置，再移动游标到查询中的第2行，提取上一行数据
START TRANSACTION;
DECLARE cursor161_2 CURSOR FOR SELECT * FROM cur_test_161 ORDER BY 1;
MOVE 6 IN cursor161_2; 
MOVE ABSOLUTE 2 IN cursor161_2; 
FETCH PRIOR FROM cursor161_2; 
CLOSE cursor161_2;
COMMIT;

DROP TABLE cur_test_161;

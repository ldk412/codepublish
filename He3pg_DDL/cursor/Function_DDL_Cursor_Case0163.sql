--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，参数为count，将游标移动到查询中随后的count行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_163;
CREATE TABLE cur_test_163 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_163 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，移动游标到查询中的count行，count>0，提取下一行数据
START TRANSACTION;
DECLARE cursor163_1 CURSOR FOR SELECT * FROM cur_test_163 ORDER BY 1;
MOVE 5 IN cursor163_1; 
FETCH FROM cursor163_1; 
CLOSE cursor163_1;
COMMIT;

-- 初始位置，移动游标到查询中的count行，count<0，提取下一行数据
START TRANSACTION;
DECLARE cursor163_2 CURSOR FOR SELECT * FROM cur_test_163 ORDER BY 1;
MOVE -3 IN cursor163_2; 
FETCH FROM cursor163_2; 
CLOSE cursor163_2;
COMMIT;

DROP TABLE cur_test_163;

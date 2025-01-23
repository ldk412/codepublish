--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为next，从当前关联位置开始提取下一行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_72;
CREATE TABLE cur_test_72 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_72 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置
START TRANSACTION;
DECLARE cursor72_1 CURSOR FOR SELECT * FROM cur_test_72 ORDER BY c_id;
FETCH NEXT FROM cursor72_1; 
CLOSE cursor72_1;
COMMIT;

-- 移动游标到任意位置
START TRANSACTION;
DECLARE cursor72_2 CURSOR FOR SELECT * FROM cur_test_72 ORDER BY c_id;
MOVE FORWARD 5 FROM cursor72_2;  
FETCH NEXT FROM cursor72_2;  
CLOSE cursor72_2;
COMMIT;

DROP TABLE cur_test_72;

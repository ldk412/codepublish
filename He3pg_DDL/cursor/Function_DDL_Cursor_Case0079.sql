--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为absolute count，游标在任意位置，count小于任意位置，抓取查询中的第count(>0)行，

-- 前置条件
DROP TABLE IF EXISTS cur_test_79;
CREATE TABLE cur_test_79 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_79 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 游标 move 到任意位置，count 小于任意位置，count > 0
START TRANSACTION;
DECLARE cursor79 CURSOR FOR SELECT * FROM cur_test_79 ORDER BY c_id;
FETCH ABSOLUTE 1 FROM cursor79;  
MOVE FORWARD 3 FROM cursor79;   
FETCH ABSOLUTE 1 FROM cursor79; 
CLOSE cursor79;
COMMIT;

DROP TABLE cur_test_79;



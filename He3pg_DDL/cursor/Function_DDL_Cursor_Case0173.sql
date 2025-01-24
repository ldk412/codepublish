--  @owner: liangxiaohai
--  @testpoint:开启事务移动游标位置，初始位置为0，移动游标到前边的一行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_173;
CREATE TABLE cur_test_173 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_173 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，移动游标到前边的一行，提取下一行数据
START TRANSACTION;
DECLARE cursor173 CURSOR FOR SELECT * FROM cur_test_173 ORDER BY 1;
MOVE PRIOR IN cursor173; 
FETCH FROM cursor173; 
CLOSE cursor173;
COMMIT;

DROP TABLE cur_test_173;

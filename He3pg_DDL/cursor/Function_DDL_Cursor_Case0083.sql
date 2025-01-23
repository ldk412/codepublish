--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为forward count(count>0)，从当前关联位置开始，抓取后面的count行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_83;
CREATE TABLE cur_test_83 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_83 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置
START TRANSACTION;
DECLARE cursor83_1 CURSOR FOR SELECT * FROM cur_test_83 ORDER BY c_id;
FETCH FORWARD 3 FROM cursor83_1;
CLOSE cursor83_1;
COMMIT;

-- 游标move到任意位置，count>0
START TRANSACTION;
DECLARE cursor83_2 CURSOR FOR SELECT * FROM cur_test_83 ORDER BY c_id;
MOVE FORWARD 3 IN cursor83_2;
FETCH FORWARD 2 FROM cursor83_2;
CLOSE cursor83_2;
COMMIT;

DROP TABLE cur_test_83;



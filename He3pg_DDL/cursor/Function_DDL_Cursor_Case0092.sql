--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为backward count,从当前关联位置开始，count=0,有数据的话，重新抓取当前行；

--前置条件

DROP TABLE IF EXISTS cur_test_92;
CREATE TABLE cur_test_92 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_92 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，count=0
START TRANSACTION;
DECLARE cursor92_1 CURSOR FOR SELECT * FROM cur_test_92 ORDER BY c_id;
FETCH BACKWARD 0 FROM cursor92_1;  -- 重新抓取当前行（初始位置）
CLOSE cursor92_1;
COMMIT;

-- 移动游标到任意位置，count=0
START TRANSACTION;
DECLARE cursor92_2 CURSOR FOR SELECT * FROM cur_test_92 ORDER BY c_id;
MOVE FORWARD 3 FROM cursor92_2;  -- 移动游标到第4行
FETCH BACKWARD 0 FROM cursor92_2;  -- 重新抓取当前行（第4行）
CLOSE cursor92_2;
COMMIT;

DROP TABLE cur_test_92;


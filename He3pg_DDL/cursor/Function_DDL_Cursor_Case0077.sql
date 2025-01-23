--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据

-- 前置条件
DROP TABLE IF EXISTS cur_test_77;
CREATE TABLE cur_test_77 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_77 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 使用 FETCH LAST 提取最后一行数据
START TRANSACTION;
DECLARE cursor77_1 CURSOR FOR SELECT * FROM cur_test_77 ORDER BY c_id;
FETCH LAST FROM cursor77_1;  -- 提取最后一行数据
CLOSE cursor77_1;
COMMIT;



DROP TABLE cur_test_77;
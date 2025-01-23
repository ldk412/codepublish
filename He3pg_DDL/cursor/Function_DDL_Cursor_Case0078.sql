--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为absolute count，抓取查询中的第count(>0)行；

-- 前置条件
DROP TABLE IF EXISTS cur_test_78;
CREATE TABLE cur_test_78 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_78 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 游标在起始位置，count > 0
START TRANSACTION;
DECLARE cursor78_1 CURSOR FOR SELECT * FROM cur_test_78 ORDER BY c_id;
FETCH ABSOLUTE 3 FROM cursor78_1;  -- 提取第3行数据
CLOSE cursor78_1;
COMMIT;

DROP TABLE cur_test_78;

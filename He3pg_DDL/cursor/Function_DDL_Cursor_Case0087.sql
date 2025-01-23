--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为count，抓取随后的count行,count>0；

-- 前置条件
DROP TABLE IF EXISTS cur_test_87;
CREATE TABLE cur_test_87 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_87 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 初始位置，count > 0，无效数字，不在结果集的行数内
START TRANSACTION;
DECLARE cursor87 CURSOR FOR SELECT * FROM cur_test_87 ORDER BY c_id;
FETCH 8 FROM cursor87;  -- 尝试抓取第8行，但结果集中只有6行
CLOSE cursor87;
COMMIT;

DROP TABLE cur_test_87;


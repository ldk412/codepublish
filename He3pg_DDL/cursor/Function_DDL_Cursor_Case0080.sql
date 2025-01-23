--  @owner: liangxiaohai
--  @testpoint:开启事务提取数据，参数为absolute count，从末尾抓取查询中的第abs(count)(<=0)行;


-- 前置条件
DROP TABLE IF EXISTS cur_test_80;
CREATE TABLE cur_test_80 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_80 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 游标在起始位置，count<=0,从末尾抓取第abs(count)行
START TRANSACTION;
DECLARE cursor80 CURSOR FOR SELECT * FROM cur_test_80 ORDER BY c_id;
FETCH ABSOLUTE -1 FROM cursor80;
FETCH ABSOLUTE 0 FROM cursor80;
CLOSE cursor80;
COMMIT;

-- 删除表 cur_test_80
DROP TABLE cur_test_80;



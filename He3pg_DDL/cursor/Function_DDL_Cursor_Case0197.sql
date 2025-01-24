--  @owner: liangxiaohai
-- @testpoint: 创建列存分区表，开启事务声明游标

-- 前置条件
DROP TABLE IF EXISTS cur_test_197;

CREATE TABLE cur_test_197 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
) PARTITION BY RANGE (c_num);

-- 创建分区
CREATE TABLE cur_test_197_p1 PARTITION OF cur_test_197 FOR VALUES FROM (MINVALUE) TO (50);
CREATE TABLE cur_test_197_p2 PARTITION OF cur_test_197 FOR VALUES FROM (50) TO (100);
CREATE TABLE cur_test_197_p3 PARTITION OF cur_test_197 FOR VALUES FROM (100) TO (150);
CREATE TABLE cur_test_197_p4 PARTITION OF cur_test_197 FOR VALUES FROM (150) TO (MAXVALUE);

-- 插入数据
INSERT INTO cur_test_197 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

BEGIN;
DECLARE cursor_197_1 CURSOR FOR SELECT * FROM cur_test_197_p2 ORDER BY 1;
FETCH PRIOR FROM cursor_197_1; 
CLOSE cursor_197_1;
COMMIT;

BEGIN;
DECLARE cursor_197_2 CURSOR FOR SELECT * FROM cur_test_197_p4 ORDER BY 1;
MOVE 1 FROM cursor_197_2;
FETCH PRIOR FROM cursor_197_2; 
CLOSE cursor_197_2;
COMMIT;

-- 清理
DROP TABLE cur_test_197;

-- @owner: liangxiaohai
-- @testpoint: cursor声明游标，同一事务中定义多个同名游标，合理报错；


--前置条件
DROP TABLE IF EXISTS cur_test_30;
CREATE TABLE cur_test_30 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_30 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

START TRANSACTION;

-- 第一次声明游标
DECLARE cursor30 CURSOR FOR SELECT * FROM cur_test_30 ORDER BY c_id;

-- 第二次尝试声明同名游标（会报错）
DECLARE cursor30 CURSOR FOR SELECT * FROM cur_test_30 ORDER BY c_id;

-- 第三次尝试声明同名游标（会报错）
DECLARE cursor30 CURSOR FOR SELECT * FROM cur_test_30 ORDER BY c_id;

FETCH FROM cursor30;
CLOSE cursor30;
COMMIT;

DROP TABLE cur_test_30;
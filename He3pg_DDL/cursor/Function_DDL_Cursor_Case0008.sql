--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，验证事务结束后游标是否能继续使用，默认参数为without hold，事务结束后游标不可使用(游标自动关闭)，合理报错；

--前置条件
DROP TABLE IF EXISTS cur_test_08;
CREATE TABLE cur_test_08 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_08 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

START TRANSACTION;
DECLARE cursor8 CURSOR WITHOUT HOLD FOR SELECT * FROM cur_test_08 ORDER BY c_id;
FETCH FROM cursor8;
COMMIT;

-- 继续提取数据，提示游标不存在
FETCH FROM cursor8;

DROP TABLE cur_test_08;


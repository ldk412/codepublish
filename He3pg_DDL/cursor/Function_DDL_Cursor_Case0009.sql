--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，验证事务结束后游标是否能继续使用，参数设为with hold，事务结束后游标仍可使用；

--前置条件
DROP TABLE IF EXISTS cur_test_09;
CREATE TABLE cur_test_09 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_09 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

START TRANSACTION;
DECLARE cursor9 CURSOR WITH HOLD FOR SELECT * FROM cur_test_09 ORDER BY c_id;
FETCH FROM cursor9;
COMMIT;

-- 继续提取数据，成功
FETCH FROM cursor9;
FETCH FROM cursor9;

-- 关闭游标
CLOSE cursor9;

DROP TABLE cur_test_09;


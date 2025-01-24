--  @owner: liangxiaohai
--  @testpoint:关闭指定游标名称（close cursor_name），查看是否可继续提取数据,合理报错；

-- 前置条件
DROP TABLE IF EXISTS cur_test_175;
CREATE TABLE cur_test_175 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_175 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 关闭游标，再次提取数据，合理报错，游标不存在
START TRANSACTION;
DECLARE cursor175 CURSOR FOR SELECT * FROM cur_test_175 ORDER BY 1;
FETCH FROM cursor175; -- 提取第一行数据
CLOSE cursor175; -- 关闭游标
FETCH FROM cursor175; -- 再次尝试提取数据，此时应报错
END;

DROP TABLE cur_test_175;
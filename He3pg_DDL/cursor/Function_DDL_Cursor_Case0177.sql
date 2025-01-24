--  @owner: liangxiaohai
--  @testpoint:关闭所有游标（close all），定义多个游标，查看是否可继续提取数据，合理报错；

-- 前置条件
DROP TABLE IF EXISTS cur_test_177;
CREATE TABLE cur_test_177 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_177 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 定义多个游标，采用close all关闭游标
START TRANSACTION;
DECLARE cursor177_1 CURSOR FOR SELECT * FROM cur_test_177 ORDER BY 1;
DECLARE cursor177_2 CURSOR FOR SELECT * FROM cur_test_177 ORDER BY 1;
DECLARE cursor177_3 CURSOR FOR SELECT * FROM cur_test_177 ORDER BY 1;

FETCH FROM cursor177_1; -- 提取第一个游标的数据
FETCH FROM cursor177_2; -- 提取第二个游标的数据
FETCH FROM cursor177_3; -- 提取第三个游标的数据

CLOSE ALL; -- 关闭所有游标

-- 关闭游标后，再次提取数据，合理报错，游标不存在
FETCH FROM cursor177_2; -- 尝试从已关闭的游标提取数据，应报错
END;

DROP TABLE cur_test_177;

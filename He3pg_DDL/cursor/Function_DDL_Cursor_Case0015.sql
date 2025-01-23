--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用select限定条件(having)查询，指定游标返回的行；

--前置条件
-- 前置条件
DROP TABLE IF EXISTS cur_test_15;
CREATE TABLE cur_test_15 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_15 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(21, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(61, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 开始事务
START TRANSACTION;

-- 声明游标
DECLARE cursor15 CURSOR FOR
SELECT COUNT(c_name), c_id
FROM cur_test_15
GROUP BY c_id
HAVING c_id > 3;

-- 提取数据
FETCH FROM cursor15;

-- 关闭游标
CLOSE cursor15;

-- 提交事务
COMMIT;

-- 清理
DROP TABLE cur_test_15;


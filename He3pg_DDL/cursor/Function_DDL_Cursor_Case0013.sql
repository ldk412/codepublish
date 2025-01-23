--  @owner: liangxiaohai
-- @testpoint: cursor声明游标，使用select限定条件(union)查询，指定游标返回的行；

--前置条件
-- 前置条件
DROP TABLE IF EXISTS cur_test_13_01;
DROP TABLE IF EXISTS cur_test_13_02;

CREATE TABLE cur_test_13_01 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_13_01 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(21, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(61, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

CREATE TABLE cur_test_13_02 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10)
);

INSERT INTO cur_test_13_02 VALUES
(2, 22, 'Geoge', 'Hainan'),
(32, 54, 'Hebe', 'Taiwan'),
(12, 59, 'Ivail', 'HongKong'),
(24, 946, 'Jack', 'Shanghai'),
(51, 117, 'Kathy', 'Qinghai'),
(26, 253, 'Laura', 'Xian');

-- 开始事务
START TRANSACTION;

-- 声明游标
DECLARE cursor13 CURSOR FOR
SELECT c_name FROM cur_test_13_01 WHERE CAST(c_id AS TEXT) LIKE '%1'
UNION
SELECT c_name FROM cur_test_13_02 WHERE CAST(c_id AS TEXT) LIKE '2%' ORDER BY 1;

-- 提取数据
FETCH FROM cursor13;

-- 关闭游标
CLOSE cursor13;

-- 提交事务
COMMIT;

-- 清理
DROP TABLE cur_test_13_01;
DROP TABLE cur_test_13_02;


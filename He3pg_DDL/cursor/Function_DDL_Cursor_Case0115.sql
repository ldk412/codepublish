--  @owner: liangxiaohai
-- @testpoint: 结合存储过程，显式游标，定义动态游标，提取多个游标到同一变量；

-- 前置条件
DROP TABLE IF EXISTS cur_test_115;
CREATE TABLE cur_test_115 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_115 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标的使用，提取多个游标到同一变量；
DROP PROCEDURE IF EXISTS cursor_ftest_115;
CREATE OR REPLACE PROCEDURE cursor_ftest_115()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_city VARCHAR(10);
    c115_1 REFCURSOR; -- 定义动态游标
    c115_2 REFCURSOR; -- 定义动态游标
    c115_3 REFCURSOR; -- 定义动态游标
    sql_str TEXT;
BEGIN
    sql_str := 'SELECT c_city FROM cur_test_115 WHERE c_id >= 5';
    OPEN c115_1 FOR EXECUTE sql_str; -- 打开第一个游标
    OPEN c115_2 FOR EXECUTE sql_str; -- 打开第二个游标
    OPEN c115_3 FOR EXECUTE sql_str; -- 打开第三个游标

    FETCH c115_1 INTO fet_city; -- 从第一个游标提取数据
    RAISE INFO 'fetch results1:%', fet_city;

    FETCH c115_2 INTO fet_city; -- 从第二个游标提取数据
    RAISE INFO 'fetch results2:%', fet_city;

    FETCH c115_3 INTO fet_city; -- 从第三个游标提取数据
    RAISE INFO 'fetch results3:%', fet_city;

    CLOSE c115_1; -- 关闭第一个游标
    CLOSE c115_2; -- 关闭第二个游标
    CLOSE c115_3; -- 关闭第三个游标
END;
$$;

-- 调用存储过程
CALL cursor_ftest_115();

-- 清理环境
DROP TABLE cur_test_115;
DROP PROCEDURE cursor_ftest_115;
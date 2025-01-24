--  @owner: liangxiaohai
--  @testpoint:结合存储过程，显式游标，定义动态游标，提取同一游标到多个变量；


-- 前置条件
DROP TABLE IF EXISTS cur_test_114;
CREATE TABLE cur_test_114 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_114 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标的使用，提取同一游标到多个变量；
DROP PROCEDURE IF EXISTS cursor_ftest_114;
CREATE OR REPLACE PROCEDURE cursor_ftest_114()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_city1 VARCHAR(10);
    fet_city2 VARCHAR(10);
    fet_city3 VARCHAR(10);
    c114 REFCURSOR; -- 定义动态游标
    sql_str TEXT;
BEGIN
    sql_str := 'SELECT c_city FROM cur_test_114 WHERE c_id >= 5';
    OPEN c114 FOR EXECUTE sql_str; -- 使用 EXECUTE 打开动态游标
    FETCH c114 INTO fet_city1; -- 提取第一个结果
    FETCH c114 INTO fet_city2; -- 提取第二个结果
    FETCH c114 INTO fet_city3; -- 提取第三个结果
    RAISE INFO 'fetch results1:%', fet_city1; -- 打印第一个结果
    RAISE INFO 'fetch results2:%', fet_city2; -- 打印第二个结果
    RAISE INFO 'fetch results3:%', fet_city3; -- 打印第三个结果
    CLOSE c114; -- 关闭游标
END;
$$;

-- 调用存储过程
CALL cursor_ftest_114();

-- 清理环境
DROP TABLE cur_test_114;
DROP PROCEDURE cursor_ftest_114;
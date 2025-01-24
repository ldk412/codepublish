--  @owner: liangxiaohai
--  @testpoint:结合存储过程，显式游标，定义动态游标，提取同名游标；

-- 前置条件
DROP TABLE IF EXISTS cur_test_110;
CREATE TABLE cur_test_110 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_110 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标的使用，提取同名游标；
DROP PROCEDURE IF EXISTS cursor_ftest_110;
CREATE OR REPLACE PROCEDURE cursor_ftest_110()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_add VARCHAR(20);
    c110 REFCURSOR; -- 定义动态游标
    sql_str TEXT;
BEGIN
    sql_str := 'SELECT c_add FROM cur_test_110 WHERE c_id <= 5';
    OPEN c110 FOR EXECUTE sql_str; -- 使用 EXECUTE 打开动态游标
    FETCH c110 INTO fet_add; -- 提取游标数据
    RAISE INFO 'fetch results:%', fet_add; -- 打印提取结果
    CLOSE c110; -- 关闭游标
END;
$$;

CALL cursor_ftest_110();

DROP TABLE cur_test_110;
DROP PROCEDURE cursor_ftest_110;
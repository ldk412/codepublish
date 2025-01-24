--  @owner: liangxiaohai
--  @testpoint:结合存储过程，显式游标，定义动态游标，提取游标到匹配的变量类型；

-- 前置条件
DROP TABLE IF EXISTS cur_test_112;
CREATE TABLE cur_test_112 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_112 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标的使用，提取游标到匹配的变量类型；
DROP PROCEDURE IF EXISTS cursor_ftest_112;
CREATE OR REPLACE PROCEDURE cursor_ftest_112()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_num INT;
    c112 REFCURSOR; -- 定义动态游标
    sql_str TEXT;
BEGIN
    sql_str := 'SELECT c_num FROM cur_test_112 WHERE c_id <= 5';
    OPEN c112 FOR EXECUTE sql_str; -- 使用 EXECUTE 打开动态游标
    FETCH c112 INTO fet_num; -- 提取游标数据到匹配的变量
    RAISE INFO 'fetch results:%', fet_num; -- 打印提取结果
    CLOSE c112; -- 关闭游标
END;
$$;

-- 调用存储过程
CALL cursor_ftest_112();

-- 清理环境
DROP TABLE cur_test_112;
DROP PROCEDURE cursor_ftest_112;

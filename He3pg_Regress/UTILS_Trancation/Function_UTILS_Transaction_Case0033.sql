-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 33：在事务中创建存储过程并提交
-- 预期：成功（存储过程创建后提交，存储过程存在）
DROP View IF EXISTS v_comm_test;
DROP TABLE IF EXISTS comm_test;
CREATE TABLE comm_test (id INT);

BEGIN;
CREATE OR REPLACE PROCEDURE proc_comm_test()
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO comm_test (id) VALUES (100);
END;
$$;
COMMIT;
-- 预期：成功（存储过程存在）
CALL proc_comm_test();
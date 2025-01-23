-- @testpoint: 创建游标后回滚，合理报错
-- @owner: fanfada

--step1：开始事务;expect：成功
START TRANSACTION;
--step2：创建游标;expect：成功
DECLARE CURSOR_ABORT_040 CURSOR FOR SELECT count(*) FROM pg_tables ORDER BY 1;

--step3：抓取头3行到游标CURSOR_ABORT_040里;expect：成功
FETCH FORWARD 3 FROM CURSOR_ABORT_040;
--step4：回滚事务     expect：成功
rollback;
--step5：抓取头3行到游标cursor1里;expect：失败
FETCH FORWARD 3 FROM CURSOR_ABORT_040;

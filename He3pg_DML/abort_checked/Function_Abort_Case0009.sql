-- @testpoint: 创建二级分区表后回滚，合理报错
-- @owner: fanfada

--step1：开始事务；expect：成功
DROP TABLE if exists T_ABORT_009 CASCADE;
START TRANSACTION;

--step2：创建分区表；expect：成功
-- 创建顶级分区表，按 month_code 进行列表分区
CREATE TABLE T_ABORT_009
(
    month_code VARCHAR(30) NOT NULL,
    dept_code  VARCHAR(30) NOT NULL,
    user_no    VARCHAR(30) NOT NULL,
    sales_amt  INT
)
    PARTITION BY LIST (month_code);

-- 创建主分区 p_201901
CREATE TABLE T_ABORT_009_p_201901 PARTITION OF T_ABORT_009
    FOR VALUES IN ('201902');

-- 创建主分区 p_201902
CREATE TABLE T_ABORT_009_p_201902 PARTITION OF T_ABORT_009
    FOR VALUES IN ('201903');

--step3：插入数据；expect：成功
insert into T_ABORT_009
values ('201902', '1', '1', 1);
insert into T_ABORT_009
values ('201902', '2', '1', 1);
insert into T_ABORT_009
values ('201902', '1', '1', 1);
insert into T_ABORT_009
values ('201903', '2', '1', 1);
insert into T_ABORT_009
values ('201903', '1', '1', 1);
insert into T_ABORT_009
values ('201903', '2', '1', 1);

--step4：查看分区表；expect：成功
SELECT *
FROM T_ABORT_009;


--step5：回滚； expect：成功
rollback;

--step6：查看分区表；expect：失败
SELECT *
FROM T_ABORT_009;

--step7：清理环境     expect：成功
DROP TABLE if exists T_ABORT_009 CASCADE;

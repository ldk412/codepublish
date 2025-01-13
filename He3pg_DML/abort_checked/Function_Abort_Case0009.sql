
-- @testpoint: 创建二级分区表后回滚，合理报错

--step1：开始事务；expect：成功
DROP TABLE if exists T_ABORT_009 CASCADE;
START TRANSACTION;

--step2：创建分区表；expect：成功
CREATE TABLE T_ABORT_009
(
    month_code VARCHAR2 ( 30 ) NOT NULL ,
    dept_code  VARCHAR2 ( 30 ) NOT NULL ,
    user_no    VARCHAR2 ( 30 ) NOT NULL ,
    sales_amt  int
)
PARTITION BY LIST (month_code) SUBPARTITION BY LIST (dept_code)
(
  PARTITION p_201901 VALUES ( '201902' )
  (
    SUBPARTITION p_201901_a VALUES ( '1' ),
    SUBPARTITION p_201901_b VALUES ( '2' )
  ),
  PARTITION p_201902 VALUES ( '201903' )
  (
    SUBPARTITION p_201902_a VALUES ( '1' ),
    SUBPARTITION p_201902_b VALUES ( '2' )
  )
);

--step3：插入数据；expect：成功
insert into T_ABORT_009 values('201902', '1', '1', 1);
insert into T_ABORT_009 values('201902', '2', '1', 1);
insert into T_ABORT_009 values('201902', '1', '1', 1);
insert into T_ABORT_009 values('201903', '2', '1', 1);
insert into T_ABORT_009 values('201903', '1', '1', 1);
insert into T_ABORT_009 values('201903', '2', '1', 1);

--step4：查看分区表；expect：成功
SELECT * FROM  T_ABORT_009;


--step5：回滚； expect：成功
ABORT;

--step6：查看分区表；expect：失败
SELECT * FROM  T_ABORT_009;

--step7：清理环境     expect：成功
DROP TABLE if exists T_ABORT_009 CASCADE;
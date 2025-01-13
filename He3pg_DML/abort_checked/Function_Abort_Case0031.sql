
-- @testpoint: 重建索引后回滚

--step1：创建表;expect：成功
DROP TABLE IF EXISTS T_ABORT_031 CASCADE;
DROP INDEX IF EXISTS I_ABORT_031 CASCADE;
CREATE TABLE T_ABORT_031
(
    C_CUSTOMER_SK            integer               not null,
    C_CUSTOMER_ID            char(16)              not null,
    C_CURRENT_CDEMO_SK       integer                       ,
    C_CURRENT_HDEMO_SK       integer                       ,
    C_CURRENT_ADDR_SK        integer                       ,
    C_FIRST_SHIPTO_DATE_SK   integer                       ,
    C_FIRST_SALES_DATE_SK    integer                       ,
    C_SALUTATION             char(10)                      ,
    C_FIRST_NAME             char(20)                      ,
    C_LAST_NAME              char(30)                      ,
    C_PREFERRED_CUST_FLAG    char(1)                       ,
    C_BIRTH_DAY              integer                       ,
    C_BIRTH_MONTH            integer                       ,
    C_BIRTH_YEAR             integer                       ,
    C_BIRTH_COUNTRY          varchar(20)                   ,
    C_LOGIN                  char(13)                      ,
    C_EMAIL_ADDRESS          char(50)                      ,
    C_LAST_REVIEW_DATE       char(10)
)WITH (ORIENTATION = ROW);
--step2：创建索引;expect：成功
CREATE INDEX I_ABORT_031 ON T_ABORT_031 (C_CUSTOMER_SK);
--step3：查看索引名称;expect：成功
SELECT RELNAME FROM PG_CLASS WHERE RELNAME IN('i_abort_031');
--step4：开始事务;expect：成功
START TRANSACTION;
--step5：重建索引;expect：成功
REINDEX INDEX I_ABORT_031;
REINDEX TABLE T_ABORT_031;
--step6：回滚事务;expect：成功
ABORT;
--step7：查看索引名称;expect：成功
SELECT RELNAME FROM PG_CLASS WHERE RELNAME IN('i_abort_031');
--step8:清理环境;expect：成功
DROP INDEX I_ABORT_031;
DROP TABLE T_ABORT_031;

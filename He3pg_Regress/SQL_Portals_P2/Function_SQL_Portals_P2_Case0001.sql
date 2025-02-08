-- @testpoint: Regress, Function, SQL_Portals_P2
-- @owner: zhangrongzhen 
-- 测试用例1：创建 onek 表，成功
DROP TABLE IF EXISTS onek;
CREATE TABLE onek (
    unique1     int4,
    unique2     int4,
    two         int4,
    four        int4,
    ten         int4,
    twenty      int4,
     hundred     int4,
    thousand    int4,
    twothousand int4,
    fivethous   int4,
    tenthous    int4,
    odd         int4,
    even        int4,
    stringu1    name,
    stringu2    name,
    string4     bpchar
);


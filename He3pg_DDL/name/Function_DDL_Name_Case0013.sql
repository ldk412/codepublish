-- @owner: huangwei
-- @testpoint: 列名有特殊字符合理报错

--step1:创建表中带有特殊字符的列名;expect:syntax error at or near "@"
DROP TABLE IF EXISTS AABBB63;
CREATE TABLE AABBB63(BBA@AAAAAAAAAAAAAA！AAAAAAAAAAAAAAAA#AAAAAAAAAAA好AAAAAABBB63 CHAR(20) PRIMARY KEY,ID int);

--step2:向表插入数据;expect:relation "aabbb63" does not exist
INSERT INTO AABBB63 VALUES('2012-07-12',789);
INSERT INTO AABBB63 VALUES('2013-07-12',852);
INSERT INTO AABBB63 VALUES('2014-07-12',453);

--step3:查询表数据;expect:relation "aabbb63" does not exist
SELECT * FROM AABBB63 order by  BBA@AAAAAAAAAAAAAA！AAAAAAAAAAAAAAAA#AAAAAAAAAAA好AAAAAABBB63  DESC;

--step4:清理环境;expect:成功
DROP TABLE IF EXISTS AABBB63;

--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，定义游标类型，类型名为有效值

--前置条件
drop table if exists cur_test_63;
create table cur_test_63(c_id int,c_num int,c_name varchar(10),c_city varchar(10),c_add varchar(20));
insert into cur_test_63 values(1,18,'Allen','Beijing','AAAAABAAAAA'),(2,368,'Bob','Shanghai','AAAAACAAAAA'),
                           (3,59,'Cathy','Shenzhen','AAAAADAAAAA'),(4,96,'David','Suzhou','AAAAAEAAAAA'),
                           (5,17,'Edrwd','Fenghuang','AAAAAFAAAAA'),(6,253,'Fendi','Changsha','AAAAAGAAAAA');

--以字母开头
DROP FUNCTION IF EXISTS cursor_ftest_63_01;
CREATE OR REPLACE FUNCTION cursor_ftest_63_01()
RETURNS REFCURSOR
AS $$
DECLARE
    ref_cursor REFCURSOR;
BEGIN
    OPEN ref_cursor FOR SELECT c_name FROM cur_test_63 WHERE c_id = 6;
    RETURN ref_cursor;
END;
$$ LANGUAGE plpgsql;

--以下划线开头
DROP FUNCTION IF EXISTS cursor_ftest_63_02;
CREATE OR REPLACE FUNCTION cursor_ftest_63_02()
RETURNS REFCURSOR
AS $$
DECLARE
    _refcurs REFCURSOR;
BEGIN
    OPEN _refcurs FOR SELECT c_name FROM cur_test_63 WHERE c_id = 6;
    RETURN _refcurs;
END;
$$ LANGUAGE plpgsql;
drop table cur_test_63;


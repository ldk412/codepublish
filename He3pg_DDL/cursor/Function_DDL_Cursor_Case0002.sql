--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，游标名为无效参数，合理报错；

--前置条件
drop table if exists cur_test_02;
create table cur_test_02(c_id int,c_num int,c_name varchar(10),c_city varchar(10),c_add varchar(20));
insert into cur_test_02 values(1,18,'Allen','Beijing','AAAAABAAAAA'),(2,368,'Bob','Shanghai','AAAAACAAAAA'),
                           (3,59,'Cathy','Shenzhen','AAAAADAAAAA'),(4,96,'David','Suzhou','AAAAAEAAAAA'),
                           (5,17,'Edrwd','Fenghuang','AAAAAFAAAAA'),(6,253,'Fendi','Changsha','AAAAAGAAAAA');

--以特殊字符开头
start transaction;
DECLARE #cur CURSOR FOR SELECT * FROM cur_test_02 ORDER BY c_id;
FETCH NEXT FROM #cur;
CLOSE #cur;
COMMIT;

--以数字开头
start transaction;
DECLARE 1cur CURSOR FOR SELECT * FROM cur_test_02 ORDER BY c_id;
FETCH NEXT FROM 1cur;
CLOSE 1cur;
COMMENT;

--字母数字符号混合
start transaction;
DECLARE $_cur1 CURSOR FOR SELECT * FROM cur_test_02 ORDER BY c_id;
FETCH NEXT FROM $_cur1;
CLOSE $_cur1;
COMMIT;

drop table cur_test_02;


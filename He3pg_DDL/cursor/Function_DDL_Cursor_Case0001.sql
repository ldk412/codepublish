--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，游标名为有效参数，命名部分不规范, 合理报错；

--前置条件
drop table if exists cur_test_01;
create table cur_test_01(c_id int,c_num int,c_name varchar(10),c_city varchar(10),c_add varchar(20));
insert into cur_test_01 values(1,18,'Allen','Beijing','AAAAABAAAAA'),(2,368,'Bob','Shanghai','AAAAACAAAAA'),
                           (3,59,'Cathy','Shenzhen','AAAAADAAAAA'),(4,96,'David','Suzhou','AAAAAEAAAAA'),
                           (5,17,'Edrwd','Fenghuang','AAAAAFAAAAA'),(6,253,'Fendi','Changsha','AAAAAGAAAAA');

--以字母开头
start transaction;

DECLARE cursor1 CURSOR FOR SELECT * FROM cur_test_01 ORDER BY c_id;

FETCH NEXT FROM cursor1;

CLOSE cursor1;
COMMIT;

--以下划线开头
start transaction;
DECLARE _curs1 CURSOR FOR SELECT * FROM cur_test_01 ORDER BY c_id;
FETCH NEXT FROM _curs1;
CLOSE _curs1;
COMMIT;

--字母数字符号混合，不符合
start transaction;
DECLARE cur#1 CURSOR FOR SELECT * FROM cur_test_01 ORDER BY c_id;
FETCH NEXT FROM cur#1;
CLOSE cur#1;
COMMIT;

drop table cur_test_01;



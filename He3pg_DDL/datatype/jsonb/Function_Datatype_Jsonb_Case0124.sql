
-- @testpoint: 结合游标使用jsonb数据类型
-- @owner: yuchen

drop table if exists tab1301;
create table tab1301(c_id int,c_num int,c_name varchar(10),c_add jsonb);
insert into tab1301 values
(1,18,'Allen','["Beijing",{"wx":789654123},"AAAAABAAAAA"]'),
(2,368,'Bob','["Shanghai",158,"AAAAACAAAAA"]'),
(3,59,'Cathy','["false","AAAAADAAAAA"]'),
(4,96,'David','["Suzhou","true","AAAAAEAAAAA"]'),
(5,17,'Edrwd','["Fenghuang",null]'),
(6,253,'Fendi','["Changsha",true,"AAAAAGAAAAA"]');

--以字母开头
DO $$
DECLARE
    cursor1 CURSOR FOR select * from tab1301 order by 4;
BEGIN
    OPEN cursor1;
    CLOSE cursor1;
end;
$$ LANGUAGE plpgsql;


--以下划线开头
DO $$
    DECLARE
        _curs1 CURSOR FOR select * from tab1301 order by 4;
    BEGIN
        OPEN _curs1;
        CLOSE _curs1;
    end;
$$ LANGUAGE plpgsql;

drop table tab1301;


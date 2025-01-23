-- @testpoint: INSERT语句后带优化器full，存在的表名，合理报错
-- @owner: fanfada
insert  into hint_index_00000
values (20, 0, 10, 1, 0, -1088618496, 500000, 9, 5, 8, 'a', 'def', '2003-02-28', to_date('2002-03-18', 'YYYY-MM-DD'));

--  @owner: Lidiankun
-- 更新arrtest1表，设置整数数组i和文本数组t的第零到第二个元素
update arrtest1 set i[0:2] = array[10,11,12], t[0:2] = array['ten','eleven','twelve']
where i[1]=1;

-- 查询arrtest1表中的数据
select * from arrtest1;


DROP TABLE IF EXISTS arrtest CASCADE;
DROP TABLE IF EXISTS arrtest_s CASCADE;
DROP TABLE IF EXISTS arrtest1 CASCADE;



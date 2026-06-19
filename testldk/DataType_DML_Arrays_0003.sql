--  @owner: Lidiankun
--将 arrtest 表中c列为空数组的记录的e列的前三个元素分别更新为 1.1、2.2 和 3.3。
UPDATE arrtest SET e[0] = '33333.0' where a[1]=16;
UPDATE arrtest SET e[1] = '2.2'where arrtest.c='{}';



select * from arrtest;
-- @testpoint: Regress, Function, DML_Arrays
-- @owner: wuxiaofeng 
-- 测试 `unnest` 函数
SELECT unnest(array[1,2,3]);
SELECT * FROM unnest(array[1,2,3]);
SELECT unnest(array[1,2,3,4.5]::float8[]);
SELECT unnest(array[1,2,3,4.5]::numeric[]);
SELECT unnest(array[1,2,3,null,4,null,null,5,6]);
SELECT unnest(array[1,2,3,null,4,null,null,5,6]::text[]);
SELECT abs(unnest(array[1,2,null,-3]));
SELECT array_remove(array[1,2,2,3], 2);
SELECT array_remove(array[1,2,2,3], 5);
SELECT array_remove(array[1,NULL,NULL,3], NULL);
SELECT array_remove(array['A','B','DD','B'],'B');
SELECT array_remove(array[1,NULL,3],NULL,NULL);
SELECT array_replace(array[1,2,5,4],5,3);
SELECT array_replace(array[1,2,5,4],5,NULL);
SELECT array_replace(array[1,2,NULL,4,NULL],NULL,5);
SELECT array_replace(array['A','B','DD','B'],'B','CC');
SELECT array_replace(array[1,NULL,3],NULL,NULL);
SELECT array_replace(array['AB',NULL,'CDE'],NULL,'12');

-- 清理环境
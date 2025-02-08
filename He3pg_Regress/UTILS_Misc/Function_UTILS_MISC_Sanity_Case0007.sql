-- @testpoint: Regress, Function, UTILS_MISC_Sanity
-- @owner: wuxiaofeng 
-- 用例描述3：检查系统目录中是否存在未固定的初始化对象
-- 预期结果：部分失败（某些系统目录可能包含未固定的初始化对象）
DO $$
DECLARE
  relnm TEXT;
  reloid OID;
  shared BOOL;
  lowoid OID;
  pinned BOOL;
BEGIN
  FOR relnm, reloid, shared IN
    SELECT relname, oid, relisshared
    FROM pg_class
    WHERE relhasoids AND oid < 16384
    ORDER BY 1
  LOOP
    EXECUTE 'SELECT MIN(oid) FROM ' || relnm INTO lowoid;
    CONTINUE WHEN lowoid IS NULL OR lowoid >= 16384;

    IF shared THEN
      pinned := EXISTS(
        SELECT 1
        FROM pg_shdepend
        WHERE refclassid = reloid AND refobjid = lowoid AND deptype = 'p'
      );
    ELSE
      pinned := EXISTS(
        SELECT 1
        FROM pg_depend
        WHERE refclassid = reloid AND refobjid = lowoid AND deptype = 'p'
      );
    END IF;

    IF NOT pinned THEN
      RAISE NOTICE '% contains unpinned initdb-created object(s)', relnm;
    END IF;
  END LOOP;
END$$;
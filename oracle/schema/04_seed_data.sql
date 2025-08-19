-- 04_seed_data.sql
-- Seeds demo data.

INSERT INTO departments(name, region) VALUES ('Engineering','APAC');
INSERT INTO departments(name, region) VALUES ('Sales','EMEA');
INSERT INTO departments(name, region) VALUES ('Finance','NA');
INSERT INTO departments(name, region) VALUES ('HR','LATAM');

BEGIN
  FOR i IN 1..1000 LOOP
    INSERT INTO employees(first_name, last_name, email, phone, hire_date, job_title, salary, dept_id, status)
    VALUES (
      'Emp' || i,
      'Ln' || i,
      'emp' || i || '@example.com',
      '900000000' || MOD(i,10),
      SYSDATE - DBMS_RANDOM.VALUE(0, 2000),
      CASE MOD(i,5) WHEN 0 THEN 'SDE' WHEN 1 THEN 'SDET' WHEN 2 THEN 'Analyst' WHEN 3 THEN 'Manager' ELSE 'Support' END,
      ROUND(DBMS_RANDOM.VALUE(30000,200000),2),
      MOD(i,4)+1,
      CASE WHEN MOD(i,9)=0 THEN 'INACTIVE' ELSE 'ACTIVE' END
    );
  END LOOP;
  COMMIT;
END;
/

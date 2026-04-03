--Display first record of emp using explicit cursor use rowtype
set serveroutput on
declare
--declare cursor
cursor cur2 IS select * from emp;
--declare cursor variable
edata emp%ROWTYPE;
begin
open cur2;
fetch cur2 INTO edata;
dbms_output.put_line('Employee Name:'||edata.ENAME);
dbms_output.put_line('Employee Name:'||edata.DEPTNO);
dbms_output.put_line('Employee Name:'||edata.BASICSALARY);
close cur2;
end;
/
--Display first record of emp table using explicit cursor.
set serveroutput on
declare
--declare cursor
cursor cur1 IS select ename,deptno,basicsalary from emp;
--create cursor variable
enm emp.ename%TYPE;
dno emp.deptno%TYPE;
sal emp.basicsalary%TYPE;
begin
open cur1;
Fetch cur1 INTO enm,dno,sal;
dbms_output.put_line('Employee name:'||enm);
dbms_output.put_line('Department No:'||dno);
dbms_output.put_line('Salary:'||sal);
close cur1;
end;
/
--Wap that demonstrate the use of
ISOPEN if open then display ename,
deptno and salary else display message.

set serveroutput on
declare
cursor c1 IS select
ename,deptno,basicsalary from emp;
nm emp.ename%TYPE;
dno emp.deptno%TYPE;
sal emp.basicsalary%TYPE;
begin
open c1;
if c1%ISOPEN then
loop
fetch c1 into nm,dno,sal;
exit when c1%NOTFOUND;
dbms_output.put_line('Name:'||nm);
dbms_output.put_line('deptno:'||dno);
dbms_output.put_line('salary:'||sal);
end loop;
else
dbms_output.put_line('Cursor is not
open');
end if;

close c1;
end;
/
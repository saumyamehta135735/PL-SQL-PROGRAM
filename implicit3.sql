--cursor for loop display ename,design and salary
set serveroutput on
begin
for i IN (select ename,designation,Basicsalary from emp )

loop
dbms_output.put_line('Ename:'||i.ename);
dbms_output.put_line('Designation:'||i.designation);
dbms_output.put_line('Salary:'||i.basicsalary);
end loop;
end;
/
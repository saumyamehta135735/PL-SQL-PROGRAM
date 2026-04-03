--Display first record of emp table using explicit cursor.

set serveroutput on

declare
	cursor cur3 IS select ename,deptno,grosssalary,basicsalary from emp;
	enm emp.ename%TYPE;
	dno emp.deptno%TYPE;
	gs emp.grosssalary%TYPE;
	bs emp.basicsalary%TYPE;
begin
open cur3;
loop
fetch cur3 INTO enm,dno,gs,bs;
exit when cur3%notfound;
dbms_output.put_line('Employee Name:'||enm);
dbms_output.put_line('Dipartment Number:'||dno);
dbms_output.put_line('Gross Salary:'||gs);
dbms_output.put_line('Basic Salary:'||bs);
dbms_output.put_line('--------------------------------');
end loop;
close cur3;
end;
/

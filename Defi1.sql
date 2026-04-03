--WAP to add 1000 and 2000 
set serveroutput on
declare

    n1 number(4):=1000;
    n2 number(4):=2000;
    ans number(4);

begin
     
     ans:=n1+n2;
     dbms.output_put.line('sum of 1000+2000='|| ans);

end;
/
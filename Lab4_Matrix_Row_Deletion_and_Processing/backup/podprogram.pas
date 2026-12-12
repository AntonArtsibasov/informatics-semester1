unit podprogram;
{$mode objfpc}{$H+}
interface
uses
//Classes, SysUtils;
//*****объявление типа процедурного типа******
type
TFunc = function(x:real):real;//объявление процедурного типа
//*****объявление функции процедурного типа******
function FLOG(x:real):real;
function FSQR(x:real):real;
function FSIN(x:real):real;
//**** объявление функций вычисления

function M_Trapec(va,vb:real;var
it:integer;veps:real;vn:integer;vFunc:TFunc):real;
function M_Parabol(va,vb:real;var
it:integer;veps:real;vn:integer;vFunc:TFunc):real;
function M_Prymoug(va,vb:real;var
it:integer;veps:real;vn:integer;vFunc:TFunc):real;
function M_Polinoma(va,vb:real;var
it:integer;veps:real;vn:integer;vFunc:TFunc):real;
//*****************************************************************

implementation
//**************************************************
function FLOG(x:real):real;
begin
result:=ln(x+1);//exp(x);
end;



//********************************************************
function FSQR(x:real):real;
begin
result:=sqr(x);
end;
//********************************************************
function FSIN(x:real):real;
begin
result:=sin(x);
end;
//********************************************************
function M_Trapec(va,vb:real;var
it:integer;veps:real;vn:integer;vFunc:TFunc):real;
var
vS1,vS2:real;
vH:real;
x,y:real;
n:integer;
begin
it:=0;
n:=vn;//присваиваем начальное количество разбиений
repeat
x:=va;
vS1:=0;
vH:=(vb-va)/n;
vS1:=vh*((abs(vFunc(va))+abs(vFunc(vb)))/2);
while(x<=(vb-vH)) do // начинаем этот цикл.
begin
y:=abs(vFunc(x)); // по мере нарастания х, вычисляем значения у в них.
vS1:=vS1+y*vh; // с каждым шагом наращиваем площадь.
x:=x+vh; // наращиваем х(движемся далее по циклу).
end; // конец цикла.
x:=va;
vS2:=0;
n:=n*2;//удваиваем количество разбиений
vH:=(vb-va)/n;
vS2:=vh*((abs(vFunc(va))+abs(vFunc(vb)))/2);
while(x<=(vb-vH)) do // начинаем этот цикл.
begin
y:=abs(vFunc(x)); // по мере нарастания х, вычисляем значения у в них.
vS2:=vS2+y*vh; // с каждым шагом наращиваем площадь.
x:=x+vh; // наращиваем х(движемся далее по циклу).
end; // конец цикла.
inc(it);


until abs(vS2-vS1)<veps;
result:=vS2;
end;
//********************************************************
function M_Parabol(va,vb:real;var
it:integer;veps:real;vn:integer;vFunc:TFunc):real;
var
vS,vSS,vS1,vS2:real;
vH:real;
x:real;
n:integer;
begin
it:=0;
vSS:=0;
n:=vn;//присваиваем начальное количество разбиений
repeat
vH:=(vb-va)/n;
x:=va+vH;
vS1:=0;
while(x<=vb) do // начинаем этот цикл.
begin
vS1:=vS1+abs(vFunc(x)); // с каждым шагом наращиваем площадь.
x:=x+2*vh; // наращиваем х(движемся далее по циклу).
end; // конец цикла.
x:=va;
vS2:=0;
while(x<=vb) do // начинаем этот цикл.
begin
vS2:=vS2+abs(vFunc(x)); // с каждым шагом наращиваем площадь.
x:=x+2*vh; // наращиваем х(движемся далее по циклу).
end; // конец цикла.
vS:=(vH/3)*(abs(vFunc(va))+abs(vFunc(vb))+2*vS1+4*vS2);
if abs(vSS-vS)<veps then
begin
inc(it);
break;
end;
vSS:=vS;
n:=n*2;
until false;
result:=vS;
end;
//********************************************************
function M_Prymoug(va,vb:real;var


it:integer;veps:real;vn:integer;vFunc:TFunc):real;
var
vS1,vS2:real;
vH:real;
x,y:real;
n:integer;
begin
it:=0;
n:=vn;//присваиваем начальное количество разбиений
repeat
x:=va;
vS1:=0;
vH:=(vb-va)/n;
while(x<=vb) do // начинаем этот цикл.
begin
y:=abs(vFunc(x)); // по мере нарастания х, вычисляем значения у в них.
vS1:=vS1+y*vh; // с каждым шагом наращиваем площадь.
x:=x+vh; // наращиваем х(движемся далее по циклу).
end; // конец цикла.
x:=va;
vS2:=0;
n:=n*2;//удваиваем количество разбиений
vH:=(vb-va)/n;
while(x<=vb) do // начинаем этот цикл.
begin
y:=abs(vFunc(x)); // по мере нарастания х, вычисляем значения у в них.
vS2:=vS2+y*vh; // с каждым шагом наращиваем площадь.
x:=x+vh; // наращиваем х(движемся далее по циклу).
end; // конец цикла.
inc(it);
until abs(vS2-vS1)<veps;
result:=vS2;
end;
//********************************************************
function M_Polinoma(va,vb:real;var
it:integer;veps:real;vn:integer;vFunc:TFunc):real;
var
vS,vSS,vS1,vS2,vS3:real;
vH:real;
x:real;
n:integer;
begin
it:=0;
vSS:=0;



n:=vn;//присваиваем начальное количество разбиений
repeat
vH:=(vb-va)/n;
x:=va;
vS1:=0;
while(x<=vb) do // начинаем этот цикл.
begin
vS1:=vS1+abs(vFunc(x)); // с каждым шагом наращиваем площадь.
x:=x+3*vh; // наращиваем х(движемся далее по циклу).
end; // конец цикла.
x:=va+vH;
vS2:=0;
while(x<=vb) do //начинаем этот цикл.
begin
vS2:=vS2+abs(vFunc(x)); // с каждым шагом наращиваем площадь.
x:=x+3*vh; // наращиваем х(движемся далее по циклу).
end; // конец цикла.
x:=va+2*vH;
vS3:=0;
while(x<=vb) do // начинаем этот цикл.
begin
vS3:=vS3+abs(vFunc(x)); // с каждым шагом наращиваем площадь.
x:=x+3*vh; // наращиваем х(движемся далее по циклу).
end; // конец цикла.
vS:=(5*vH/288)*(19*(abs(vFunc(va))+abs(vFunc(vb)))+38*vS1+75*vS2+50*vS3);

if abs(vSS-vS)<veps then
begin
inc(it);
break;
end;
vSS:=vS;
n:=n*2;
until false;
result:=vSS;
end;
//********************************************************
end.

unit metody;

interface

uses
  Classes, SysUtils;

type
  numbInt = array [1..8] of integer;
  numbReal = array [1..8] of real;
  Tfunc = function(Nx_f: real): real;

function func1(x_f: real): real;
function func2(x_f: real): real;
function func3(x_f: real): real;
procedure vvod(var N_v, n1_v, n2_v: integer; var a_v, b_v, E_v: real);
procedure metod1(k_m1, n1_m1: integer; var it_m1: numbInt; a_m1, b_m1, E_m1: real; f_m1: Tfunc; var S_m1: numbReal);
procedure metod2(k_m2, n1_m2: integer; var it_m2: numbInt; a_m2, b_m2, E_m2: real; f_m2: Tfunc; var S_m2: numbReal);
procedure metod3(k_m3, n1_m3: integer; var it_m3: numbInt; a_m3, b_m3, E_m3: real; f_m3: Tfunc; var S_m3: numbReal);
procedure metod4(k_m4, n1_m4: integer; var it_m4: numbInt; a_m4, b_m4, E_m4: real; f_m4: Tfunc; var S_m4: numbReal);
implementation

function func1(x_f: real): real;
begin
  func1 := 1.7 * sqr(x_f) + 0.8 * (x_f) - 1.1;
end;

function func2(x_f: real): real;
begin
  func2 := sin(x_f);
end;

function func3(x_f: real): real;
begin
  func3 := ln(x_f);
end;

procedure vvod(var N_v, n1_v, n2_v: integer; var a_v, b_v, E_v: real);
begin
  writeln('Введите интервал (с начало меньшее число, а затем большее)');
  readln(a_v, b_v); //Ввод интервала
  while (a_v >= b_v) or ((N_v = 3) and ((a_v <= 0) or (b_v <= 0))) do
  begin//Проверка введенного интервала на коректность
    if (a_v >= b_v) then writeln('a>=b, что недопустимо'); //+ проверка на ОДЗ в случае если функция ln(x)
    if ((N_v = 3) and ((a_v <= 0) or (b_v <= 0))) then writeln('Поскольку функция логарифмическая, нужно, чтобы a>0 и b>0');
    writeln('Введите интервал еще раз');
    readln(a_v, b_v);
  end;
  writeln('Введите точность (E>0)');
  readln(E_v); //Ввод точности
  while (E_v <= 0) do
  begin//Проверка точности на положительность
    writeln('Точность должна быть положительным числом');
    writeln('Попробуйте ввести ее еще раз');
    readln(E_v);
  end;
  writeln('Введите количества начальных разбиений для двух случаев соответственно');
  readln(n1_v, n2_v); //Ввод двух разбиений
  while (n1_v < 1) or (n2_v < 1) do
  begin//Проверка разбиений на натуральность
    writeln('Количества начальных разбиений должны быть натуральными числами');
    writeln('Попробуйте ввести их еше раз');
    readln(n1_v, n2_v);
  end;
end;
//----------------------------------------------------------------------------—
procedure metod1(k_m1, n1_m1: integer; var it_m1: numbInt; a_m1, b_m1, E_m1: real; f_m1: Tfunc; var S_m1: numbReal);
var
  i: integer;
  S_buf: real;
begin
  it_m1[k_m1] := 0;
  S_buf := 0;
  for i := 0 to n1_m1 do
    S_buf := S_buf + ((b_m1 - a_m1) / n1_m1 * f_m1(a_m1 + i * ((b_m1 - a_m1) / n1_m1))); //Предварительное нахождение интеграла
  repeat
    begin
      S_m1[k_m1] := S_buf;
      n1_m1 := n1_m1 * 2;
      S_buf := 0;
      for i := 0 to n1_m1 do
        S_buf := S_buf + ((b_m1 - a_m1) / n1_m1 * f_m1(a_m1 + i * ((b_m1 - a_m1) / n1_m1)));
      it_m1[k_m1] := it_m1[k_m1] + 1;
    end;
  until abs(S_m1[k_m1] - S_buf) < E_m1;
end;
//----------------------------------------------------------------------------—
procedure metod2(k_m2, n1_m2: integer; var it_m2: numbInt; a_m2, b_m2, E_m2: real; f_m2: Tfunc; var S_m2: numbReal);
var
  x1, dx1, S_buf: real;
  i: integer;
  y: real;
begin
  it_m2[k_m2] := 0;
  S_buf := 0;
  y := 0;
  for i := 1 to n1_m2 - 1 do
    y := y + f_m2(a_m2 + i * ((b_m2 - a_m2) / n1_m2));
  S_buf := (b_m2 - a_m2) / n1_m2 * ((f_m2(a_m2) + f_m2(b_m2)) / 2 + y); //Предварительное нахождение интеграла
  repeat
    begin
      S_m2[k_m2] := S_buf;
      n1_m2 := n1_m2 * 2;
      y := 0;
      for i := 1 to n1_m2 - 1 do
        y := y + f_m2(a_m2 + i * ((b_m2 - a_m2) / n1_m2));
      S_buf := (b_m2 - a_m2) / n1_m2 * ((f_m2(a_m2) + f_m2(b_m2)) / 2 + y);
      it_m2[k_m2] := it_m2[k_m2] + 1;
    end;
  until abs(S_buf - S_m2[k_m2]) < E_m2;
end;
//----------------------------------------------------------------------------—
procedure metod3(k_m3, n1_m3: integer; var it_m3: numbInt; a_m3, b_m3, E_m3: real; f_m3: Tfunc; var S_m3: numbReal);
var
  i: integer;
  S_buf: real;
  y1, y2: real;
begin
  it_m3[k_m3] := 0;

  S_buf := 0;
  y1 := 0;
  y2 := 0;
  for i := 1 to n1_m3 - 1 do
  begin
    if (i mod 2) = 0 then
      y1 := y1 + f_m3(a_m3 + i * ((b_m3 - a_m3) / n1_m3))
    else
      y2 := y2 + f_m3(a_m3 + i * ((b_m3 - a_m3) / n1_m3));
  end;
  S_buf := (b_m3 - a_m3) / (3 * n1_m3) * (f_m3(a_m3) + f_m3(b_m3) + 2 * y1 + 4 * y2); //Предварительное нахождение интеграла
  repeat
    begin
      S_m3[k_m3] := S_buf;
      n1_m3 := n1_m3 * 2;
      y1 := 0;
      y2 := 0;
      for i := 1 to n1_m3 - 1 do
      begin
        if (i mod 2) = 0 then
          y1 := y1 + f_m3(a_m3 + i * ((b_m3 - a_m3) / n1_m3))
        else
          y2 := y2 + f_m3(a_m3 + i * ((b_m3 - a_m3) / n1_m3));
      end;
      S_buf := (b_m3 - a_m3) / (3 * n1_m3) * (f_m3(a_m3) + f_m3(b_m3) + 2 * y1 + 4 * y2);
      it_m3[k_m3] := it_m3[k_m3] + 1;
    end;
  until abs(S_buf - S_m3[k_m3]) < E_m3;
end;
//----------------------------------------------------------------------------—
procedure metod4(k_m4, n1_m4: integer; var it_m4: numbInt; a_m4, b_m4, E_m4: real; f_m4: Tfunc; var S_m4: numbReal);
var
  i: integer;
  S_buf: real;
  y1, y2, y3: real;
begin
  it_m4[k_m4] := 0;
  S_buf := 0;
  y1 := 0;
  y2 := 0;
  y3 := 0;
  for i := 1 to n1_m4 - 1 do
  begin
    if (i mod 4) = 0 then
      y1 := y1 + f_m4(a_m4 + i * ((b_m4 - a_m4) / n1_m4))
    else
    begin
      if (i mod 2) = 0 then
        y2 := y2 + f_m4(a_m4 + i * ((b_m4 - a_m4) / n1_m4))
      else
        y3 := y3 + f_m4(a_m4 + i * ((b_m4 - a_m4) / n1_m4));
    end;
  end;
  S_buf := 4 * (b_m4 - a_m4) / (90 * n1_m4) * (7 * (f_m4(a_m4) + f_m4(b_m4)) + 14 * y1 + 32 * y3 + 12 * y2); //Предварительное нахождение интеграла
  repeat
    begin
      S_m4[k_m4] := S_buf;
      n1_m4 := n1_m4 * 2;
      y1 := 0;
      y2 := 0;
      y3 := 0;
      for i := 1 to n1_m4 - 1 do
      begin
        if (i mod 4) = 0 then
          y1 := y1 + f_m4(a_m4 + i * ((b_m4 - a_m4) / n1_m4))
        else
        begin
          if (i mod 2) = 0 then
            y2 := y2 + f_m4(a_m4 + i * ((b_m4 - a_m4) / n1_m4))
          else
            y3 := y3 + f_m4(a_m4 + i * ((b_m4 - a_m4) / n1_m4));
        end;
      end;
      S_buf := 4 * (b_m4 - a_m4) / (90 * n1_m4) * (7 * (f_m4(a_m4) + f_m4(b_m4)) + 14 * y1 + 32 * y3 + 12 * y2);
      it_m4[k_m4] := it_m4[k_m4] + 1;
    end;
  until abs(S_buf - S_m4[k_m4]) < E_m4;
end;
end.

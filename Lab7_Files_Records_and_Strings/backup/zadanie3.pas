program zadanie3;

uses proceduri;
{Выполнил Арцибасов А.В. Вариант №1. Вычислить значение определенного интеграла от выбранной подынтегральной функции и заданных с клавиатуры интервала интегрирования, точности и двух значений начальных разбиений 4-мя методами}
type
  TRec = record
    x, y: real;
  end;
  ft = file of TRec;
  Arr = array of TRec;
//==============================================================================
{procedure vvod(var A_v: arr; var N_v: integer);
var
  j: integer;
begin
  writeln('Введите количество точек');
  readln(N_v);
  setlength(A_v, N_v);
  writeln('Вводите координаты x y самих точек');
  for j := 1 to N_v do
    readln(A_v[j].x, A_v[j].y);
end;
//==============================================================================
procedure rabota(N_r: integer; var T_r: textfile; var min_r: real; var nomer_r: integer);
var
  k: integer;
  S: string;
  w: real;
begin
  reset(T_r);
  min_r := 1.8 * 1E+308;
  k := 0;
  for k := 1 to N_r do
  begin
    read(T_r, w);
    if (w < min_r) then begin
      min_r := w;
      nomer_r := k;
    end;

  end;
end;}
//==============================================================================
var
  r, min: real;
  A: Arr;
  T: textfile;
  i, N, nomer: integer;
//==============================================================================
begin
  vvod(A, N);
  assignfile(T, 'tekst.txt');
  rewrite(T);
  i := 1;
  while i <= N do
  begin
    r := sqrt(A[i].x * A[i].x + A[i].y * A[i].y);
    write(T, r);
    i := i + 1;
    if i <= N then begin
      r := sqrt(A[i].x * A[i].x + A[i].y * A[i].y);
      writeln(T, r);
      i := i + 1;
    end;
  end;
  rabota(N, T, min, nomer);
  writeln('Номер точки с минимальным расстоянием');
  writeln(nomer);
  writeln('Само наименьшее расстояние:');
  writeln(min);
  closefile(T);
  readln(i);
end.

program Modul;
type
  gora=record
    naz:string[20];
    H:integer;
  end;
Ft=file of gora;

procedure rabota(var F1:Ft;var F2:textfile);
var
  A:gora;
begin
  reset(F1);
  assignfile(F2, 'textfile.txt');
  rewrite(F2);
  while not eof(F1) do
    begin
      read(F1,A);
      if A.H>3000
        then
          writeln(F2, A.naz:20, A.H:10);
    end;
  closefile(F1);
  closefile(F2);
end;

procedure poisk(var F:textfile;var Vg:gora);
var
  mas:array[1..10] of gora;
  i, K, imax:byte;
begin
  K:=0;
  reset(F);
  while not seekeof(F) do
    begin
      K:=K+1;
      readln(F, mas[k].naz, mas[k].H);
    end;
  closefile(F);
  imax:=1;
  for i:=1 to K do
    if mas[i].H>mas[imax].H
      then
        imax:=i;
  Vg:=mas[imax];
end;

var
  F1:Ft;
  F2:textfile;
  i,N:byte;
  A:gora;
  St:string;
  Vg:gora;
begin
  write('Количество гор -');
  readln(N);
  writeln('Введите список');
  assignfile(F1, 'tipfile.txt');
  rewrite(F1);
  for i:=1 to N do
    begin
      write('Гора - ');
      readln(A.naz);
      write('Ее высота - ');
      readln(A.H);
      write(F1,A);
    end;
  closefile(F1);
  writeln('Файл:');
  reset(F1);
  while not eof(F1) do
    begin
      read(F1,A);
      write(A.naz:20,A.H:10);
    end;
  closefile(F1);
  rabota(F1,F2);
  reset(F2);
  while not seekeof(F2) do
    begin
      readln(F2,St);
      writeln(St);
    end;
  closefile(F2);
  poisk(F2,Vg);
  writeln('Самая высокая гора - ', Vg.naz, ', ее высота - ', Vg.H);
  readln;
end.

{type
    chelovek=record
        fam: string[20];
        pol: char;
        voz: byte;
    end;
    mas=array[1..20] of chelovek;
    ft=file of chelovek;

procedure poisk (var f: ft; var men: mas; var k: byte);
var
    i: byte;
    a: chelovek;
begin
    reset(f);
    k:=0;
    while not eof(f) do
        begin
            read(f, a);
            if a.pol='m' then
                begin
                    k:=k+1;
                    men[k]:=a;
                end;
        end;
    closefile(f);
end;

var
    n, i, k: byte;
    f: ft;
    men: mas;
    a: chelovek;
begin
    writeln('Введите количество человек.');
    readln(n);
    writeln('Введите данные.');
    assignfile(f, 'chelovek.txt');
    rewrite(f);
    for i:=1 to n do
        begin
            write('Фамилия - ');
            readln(a.fam);
            write('Пол - ');
            readln(a.pol);
            write('Возраст - ');
            readln(a.voz);
            write(f, a);
        end;
    closefile(f);
    writeln('Файл:');
    reset(f);
    while not eof(f) do
        begin
            read(f, a);
            writeln(a.fam:20, a.voz:4, a.pol:4);
        end;
    closefile(f);
    poisk(f, men, k);
    if k=0
       then
            writeln('Мужчин нет.')
       else
           begin
            writeln('Мужчины:');
            for i:=1 to k do
                writeln(men[i].fam:20, men[i].voz:4);
        end;
    readln;
end.}

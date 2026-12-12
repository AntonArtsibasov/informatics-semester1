unit proceduri;

interface

uses
  Classes, SysUtils;

type
  TRec = record
    x, y: real;
  end;
  ft = file of TRec;
  Arr = array of TRec;

procedure vvod(var A_v: arr; var N_v: integer);
procedure rabota(N_r: integer; var T_r: textfile; var min_r: real; var nomer_r: integer);
implementation

procedure vvod(var A_v: arr; var N_v: integer);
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
end;

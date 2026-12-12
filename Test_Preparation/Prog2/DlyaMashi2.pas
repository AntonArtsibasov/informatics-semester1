program DlyaMashi2;
type tArr=array [1..30,1..20] of integer;
var i,j,m,n,max,i_max,j_max:integer;
    P:tArr;
  //----------------------------------------------------------------------------
  procedure vvod (i_p,j_p:integer; var m_p,n_p:integer; var P_p:tArr);
  begin
  writeln ('Введите количество строк и столбцов матрицы (m<=30, n<=20)');
  readln(m_p,n_p);
  while (m_p>30) or (n_p>20) do begin
                             writeln('Введенные m и n не соответствуют требованиям');
                             writeln('Введите их еще раз');
                             readln(m_p,n_p);
                             end;
  for i_p:=1 to m_p do
    for j_p:=1 to n_p do
      read (P_p[i_p,j_p]);
  end;
  //----------------------------------------------------------------------------
  procedure poisk (i_p,j_p,m_p,n_p:integer;P_p:tArr; var i_max_p,j_max_p,max_p:integer);
  var y:integer;
  begin
  for i_p:=1 to m_p do
    for j_p:=1 to n_p do
      if (i_p mod 2 = 0) and (P_p[i_p,j_p]>max_p) then begin
                                                       i_max_p:=i_p;
                                                       j_max_p:=j_p;
                                                       max_p:=P_p[i_p,j_p];
                                                       end;
  end;
  //----------------------------------------------------------------------------
begin
  repeat
  i_max:=0;
  j_max:=0;
  max:=-2147483648;
  vvod (i,j,m,n,P);
  poisk (i,j,m,n,P,i_max,j_max,max);
  writeln('Получившаяся матрица:');
  for i:=1 to m do
    for j:=1 to n do
      if j=n then writeln (P[i,j]:4)
             else write (P[i,j]:4);
  writeln('Максимальное число, находящееся на строке с четным номером: ',max);
  writeln('Номер четной строки максимального числа: ',i_max);
  writeln('Номер столбца максимального числа: ',j_max);
  readln(i);
  until false;
end.


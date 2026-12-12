program Laba5;
var c,c_buf,z,c_const,z_const,o:char;
    x:real;
    i,k:integer;
begin
  while c<>'N' do //Начало первой частти программы
    begin
    writeln ('Введите количество строк таблиц (1<=c<=9)');
    readln(c);
    writeln ('Введите элемент первой строки первого столбца первой таблицы');
    readln(z);
   {writeln(chr(ord(z)+0),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),'      ',chr(ord(z)+8),chr(ord(z)+8),chr(ord(z)+8),chr(ord(z)+8),chr(ord(z)+8),chr(ord(z)+8),chr(ord(z)+8),chr(ord(z)+8),chr(ord(z)+8));
    writeln(chr(ord(z)-1),chr(ord(z)+1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),'      ',chr(ord(z)-1),chr(ord(z)+7),chr(ord(z)+7),chr(ord(z)+7),chr(ord(z)+7),chr(ord(z)+7),chr(ord(z)+7),chr(ord(z)+7),chr(ord(z)+7));
    writeln(chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+2),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),'      ',chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+6),chr(ord(z)+6),chr(ord(z)+6),chr(ord(z)+6),chr(ord(z)+6),chr(ord(z)+6),chr(ord(z)+6));
    writeln(chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+3),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),'      ',chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+5),chr(ord(z)+5),chr(ord(z)+5),chr(ord(z)+5),chr(ord(z)+5),chr(ord(z)+5));
    writeln(chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+4),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),'      ',chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+4),chr(ord(z)+4),chr(ord(z)+4),chr(ord(z)+4),chr(ord(z)+4));
    writeln(chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+5),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),'      ',chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+3),chr(ord(z)+3),chr(ord(z)+3),chr(ord(z)+3));
    writeln(chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+6),chr(ord(z)-1),chr(ord(z)-1),'      ',chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+2),chr(ord(z)+2),chr(ord(z)+2));
    writeln(chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+7),chr(ord(z)-1),'      ',chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+1),chr(ord(z)+1));
    writeln(chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+8),'      ',chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)-1),chr(ord(z)+0));}
    z_const:=z;
    c_const:=c;
    while ord(c)>48 do begin
      c_buf:=c;
      while c<c_const do begin
        write(chr(ord(z_const)-1));
        c:=chr(ord(c)+1);
        end;
      c:=c_buf;
      write(z);
      while 49<ord(c) do begin
        write(chr(ord(z_const)-1));
        c:=chr(ord(c)-1);
      end;
      c:=c_buf;
      write('        ');
      while c<c_const do begin
        write(chr(ord(z_const)-1));
        c:=chr(ord(c)+1);
      end;
      c:=c_buf;
      while 48<ord(c) do begin
        write (chr(ord(z_const)+ord(c_buf)-49));
        c:=chr(ord(c)-1);
      end;
      writeln;
      c:=c_buf;
      c:=chr(ord(c)-1);
      z:=chr(ord(z)+1);
    end;
    writeln('Хотите продолжить первую часть программы? (Y/N)');
    readln(c);
  end;
  c:='Y';
  while c<>'N' do //Начало второй части программы
    begin
    k:=0;
    writeln('Введите вещественное число');
    readln(x);
    while abs(x)>=1 do begin
                      x:=x/10;
                      k:=k+1;
                      end;
    if x<>0 then while abs(x)<0.1 do begin
                                     x:=x*10;
                                     k:=k-1;
                                     end;
    if x>=0 then write('+0.')
            else write('-0.');
    for i:=1 to 9 do begin
    write(abs(trunc(x*10)):1);
    x:=x*10-trunc(x*10);
    end;
    if (abs(k)>=10) and (k>=0) then writeln('E+',k)
                               else if (k>=0) then writeln('E+0',abs(k));
    if (abs(k)>=10) and (k<0) then writeln('E-',k)
                               else if (k<0) then writeln('E-0',abs(k));
    writeln('Хотите продолжить вторую часть программы? (Y/N)');
    read(c);
    end;
  writeln('Программа завершилась');
  read(i);
end.


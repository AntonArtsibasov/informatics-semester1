program laba7;
{Выполнил Арцибасов А.В. Вариант №1. Используя уже имеющийся текстовый файл, создать типизированный. Добавить в текстовый и типизированный новые данные. Распечатать преобразованные строки текстового файла, не меняя самого текстового файла}
type
  TRec = record
    S: string[40];
    year: word;
    oc: array [1..3] of byte;
    sb: real;
  end;
  ft = file of TRec;
//==============================================================================
procedure vivod(var F1: ft);
var
  A1: TRec;
Begin
  writeln('Типизированный файл:');
  reset(F1);
  while not eof(F1) do
  begin
    read(F1, A1); //чтение значений типизированного файла
    writeln(A1.S:40, A1.year:6, A1.oc[1]:3, A1.oc[2]:2, A1.oc[3]:2, A1.sb:6:2);
  end;
  closefile(F1);
end;
//==============================================================================
var
  tip: ft;
  tx: textfile;
  i, k, N: integer;
  A: TRec;
  x, two: byte;
  B: string[40];
//==============================================================================
begin
  i := 0;
  assignfile(tx, 'tekst.txt');
  reset(tx);
  assignfile(tip, 'tip.txt');
  rewrite(tip);
  while not seekeof(tx) do //цикл работает до окончания текстового файла
  begin
    case (i mod 3) of //чтение информации в соответствии с находящимися на определенной строке данными
      0:
        begin
          readln(tx, A.S);
        end;
      1:
        begin
          readln(tx, A.year);
        end;
      2:
        begin
          read(tx, A.oc[1]);
          read(tx, A.oc[2]);
          readln(tx, A.oc[3]);
          A.sb := (A.oc[1] + A.oc[2] + A.oc[3]) / 3; //нахождение среднего балла
        end;
    end;
    if (i mod 3) = 2 then write(tip, A); //запиь в типизированный файл информации об одном студенте
    i := i + 1;
  end;
  closefile(tx);
  closefile(tip);
  vivod(tip);
  writeln('Введите количество новых студентов');
  readln(N);
  append(tx);
  reset(tip);
  seek(tip, filesize(tip)); //переход на конец текстового файла
  for i := 1 to N do //Ввод новый данных (и запись этих данных в файлы)
  begin
    writeln(tx);
    write('Введите фамилию и имя: ');
    readln(A.S);
    writeln(tx, A.S);
    write('Введите год рождения: ');
    readln(A.year);
    writeln(tx, A.year);
    write('Введите три оценки: ');
    readln(A.oc[1], A.oc[2], A.oc[3]);
    write(tx, A.oc[1], ' ', A.oc[2], ' ', A.oc[3]);
    A.sb := (A.oc[1] + A.oc[2] + A.oc[3]) / 3;
    write(tip, A);
  end;
  closefile(tx);
  closefile(tip);
  vivod(tip);
  i := 0;
  writeln('На какую оценку заменить двойки?');
  read(x);
  reset(tx);
  while not seekeof(tx) do //цикл работает до окончания текстового файла
  begin
    readln(tx, B); //B присваивает себе строку
    case (i mod 3) of //преобразования идут только в строках и ФИ и оценками
      0:
        begin
          k := 1;
          repeat//цикл посимвольно печатает строку до нахождения первого пробела
            write(B[k]);
            k := k + 1;
          until B[k] = ' ';
          writeln;
        end;
      2:
        begin
          k := 1;
          two := 0;
          for k := 1 to 5 do
            if B[k] = '2' then two := 1; //проверка оценок на наличие двойки
          if two = 1 then begin
            for k := 1 to 5 do
            begin
              if B[k] = '2' then write(x)  //напечатание оценок в зависимости от самой оценки
              else write(B[k]);
            end;
            writeln;
          end;
        end;
    end;
    i := i + 1;
  end;
  readln(i);
end.
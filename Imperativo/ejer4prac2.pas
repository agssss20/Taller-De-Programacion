program ejer4pr2;

procedure conversionABinario(dig:integer);
var resultado:integer;
begin
  resultado:=0;
  if(dig <> 0)then begin
    resultado:=dig mod 2;
    conversionABinario(dig div 2);
  end;
  writeln(resultado);
end;


procedure leerNumeros;
var num:integer;
begin
  writeln('ingrese num a convertir: ');
  readln(num);
  while(num <> 0)do begin
    writeln('numero ', num);
    writeln();
    conversionABinario(num);
    writeln();
    writeln('ingrese otro num a convertir: ');
    readln(num);
  end;
    
end;

Begin
  leerNumeros;
end.
  

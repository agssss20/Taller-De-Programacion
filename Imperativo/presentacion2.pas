program vectorespresentacion;
type

 vector = array [1..50] of integer;
  
  
procedure cargarVector(var v:vector; var dimL:integer ; ale,a,b:integer);
var i:integer;
begin
  i:=1;
  while(i <> 0)and (i<=50)do begin
    ale:=random(b-a+1)+a;
    v[i]:=ale;
    writeln(v[i]);
    readln;
    i:=i+1;
    dimL:=dimL + 1;
  
    
  end;    
end;

procedure imprimirVector(v:vector;  dimL:integer);
var i:integer;
begin
  for i:= 1 to dimL do begin
    writeln(v[i]);
  end;
  
  for i:= dimL downto 1 do begin
    writeln(v[i]);
  end;
  
end;

var
  ale,a,b,dimL:integer;
  vectorA:vector;
Begin
   ale:=0;
   
   randomize; 
     
   writeln('ingrese un extremo');
   readln(a);
     
   writeln('ingrese un otro extremo');
   readln(b); 
     
   dimL:=0;
   cargarVector(vectorA,dimL,a,b,ale);
     
   imprimirVector(vectorA,dimL);
     
     
end.

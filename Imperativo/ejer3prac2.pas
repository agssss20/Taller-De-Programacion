program ejer3pr2;
const 
  dimF=20;
  max=1550;
  min=300;
type 
  rango=1..dimF;
  vector = array [rango] of integer;
  
  
procedure cargarVector (var v: vector; var dimL: integer);

  procedure CargarVectorRecursivo (var v: vector; var dimL: integer);
  var valor: integer;
  begin
    valor:= min + random (max - min + 1);
    if (dimL < dimF)
    then begin
          dimL:= dimL + 1;
          v[dimL]:= valor;
          CargarVectorRecursivo (v, dimL);
         end;
  end;
  
begin
  dimL:= 0;
  CargarVectorRecursivo (v, dimL);
end;

procedure  ordenarVector(var v:vector ; dimL:integer);
var i, j, pos: integer; item: integer;	
		
begin
 for i:= 1 to dimL - 1 do 
 begin {busca el mínimo y guarda en pos la posición}
   pos := i;
   for j := i+1 to dimL do 
        if (v[j] < v[pos]) then pos:=j;

   {intercambia v[i] y v[pos]}
   item := v[pos];   
   v[pos] := v[i];   
   v[i] := item;
 end;
end;

procedure busquedaDicotomica(v:vector; ini,fin:rango ; dato:integer ; var pos:integer);
var medio:integer;
begin
  medio:=(ini+fin)div 2;
  writeln(' ini ' , ini , ' fin ' , fin , ' N ' , dato , ' pos ' , pos , ' medio ' , medio);
  if(ini<=fin)then begin
    if(v[medio]=dato)then
      pos:=medio
    else 
      if(v[medio] > dato) then
        busquedaDicotomica(v,ini,medio-1,dato,pos)
      else
        busquedaDicotomica(v,medio+1,fin,dato,pos);
  end  
  else
    pos:=-1;
    
end;

procedure ImprimirVector (v: vector; dimL: integer);
var
   i: integer;
begin
     for i:= 1 to dimL do
         write ('----');
     writeln;
     write (' ');
     for i:= 1 to dimL do begin
        write(v[i], ' | ');
     end;
     writeln;
     for i:= 1 to dimL do
         write ('----');
     writeln;
     writeln;
End;     

var
  dimL:integer;
  vec:vector;
  pos,n:integer;
Begin
  randomize;
  cargarVector(vec,dimL);
  writeln('vector cargado: ');
  ImprimirVector(vec,dimL);
  ordenarVector(vec,dimL);
  writeln('vector ordenado: ');
  ImprimirVector(vec,dimL);
  writeln('ingrese dato a buscar: ');
  readln(n);
  busquedaDicotomica(vec,1,dimL,n,pos);
  if(pos <> -1)then
    writeln('el dato se encuentra en la posicion: ' , pos)
  else
    writeln('el dato no se encuentra');
end.


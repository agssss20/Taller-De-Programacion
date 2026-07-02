program ej2p1;
const dimF = 300;
type
  rango = 0..300;
  oficina = record
      codI : integer;
      DNI:integer;
      valorExpensa:real;
    end;
  vectorOficina = array [1..dimF] of oficina ;
  
procedure cargarVector(var v:vectorOficina ; var dimL:rango);
 
   procedure leervector(var o:oficina);
   begin
     write('ingrese codigo de identificacion: ');
     readln(o.codI);
     if(o.codI <> -1) then begin
       writeln('ingrese DNI: ');
       readln(o.DNI);
       writeln('ingrese valor de expensa: ');
       readln(o.valorExpensa);
     end;
   end;
var
  unaOficina:oficina;
begin
  dimL:=0;
  leerVector(unaOficina);
  while (unaOficina.codI <> -1) and (dimL < dimF) do 
  begin
    dimL := dimL + 1;
    v[dimL]:= unaOficina;
    leerVector(unaOficina);
  end;
end;      

procedure insercion(var v:vectorOficina ; dimL:rango);
var i , j :rango; actual:oficina;
begin
  for i := 2 to dimL do begin
    actual:= v[i];
    j:=i-1;
    while(j > 0) and (v[j].codI > actual.codI)do
     begin
       v[j+1]:=v[j];
       j:=j-1;
     end;
    v[j+1]:=actual;
  end;
end;

procedure seleccion(var v:vectorOficina ; dimL:rango);
var i, j, pos: rango; item: oficina;	
		
begin
 for i:= 1 to dimL - 1 do 
 begin {busca el mínimo y guarda en pos la posición}
   pos := i;
   for j := i+1 to dimL do 
        if (v[j].codI < v[pos].codI) then pos:=j;

   {intercambia v[i] y v[pos]}
   item := v[pos];   
   v[pos] := v[i];   
   v[i] := item;
 end;
end;



var
  dimL:rango;
  vector:vectorOficina;
  
Begin
  cargarVector(vector,dimL);
  insercion(vector,dimL);
  seleccion(vector,dimL);
end.
 

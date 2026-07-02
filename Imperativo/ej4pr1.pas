program ej4pr1;
const dimF=20;
type
  rangoP = 0..dimF;
  rangoR = 1..6;
  producto = record
    codigo:integer;
    codigoRubro:rangoR;
    precio:real;
  end;
  
  
  lista = ^nodo;
  nodo = record
    dato:producto;
    sig:lista;
  end;
  
  
  vectorRubros = array [rangoR] of lista;
  
  vectorC = array [rangoP] of producto;
 
procedure inicializar(var v:vectorRubros);
var i:integer;
begin
  for i := 1 to 6 do begin
    v[i]:=nil;
  end;
end;

procedure leerProducto(var p:producto);
begin
  writeln('ingrese precio');
  readln(p.precio);
  if(p.precio <> -1)then begin
    writeln('ingrese codigo de producto');
    readln(p.codigo);
    writeln('ingrese codigo de rubro');
    readln(p.codigoRubro);
  end;
end;
  
procedure insertarOrdenado (var L:lista; p:producto);
var nue,ant,act:lista;
begin
  new(nue);
  nue^.dato:=p;
  act:=L;
  ant:=L;
  while(act <> nil)and(act^.dato.codigo< p.codigo)do begin
    ant:=act;
    act:=act^.sig;
  end;
  if(act=ant)then
    L:=nue
  else
    ant^.sig:=nue;
  nue^.sig:=act;
end;


procedure cargarDatosR(var v:vectorRubros);
var
  p:producto;
begin
  inicializar(v);
  leerProducto(p);
  while(p.precio <> -1)do
   begin
      insertarOrdenado(v[p.codigo],p);
      leerProducto(p);
   end;
end;

procedure imprimirCodigos(v:vectorRubros);
var i:integer;
begin
  for i:= 1 to 6 do begin
    while(v[i]<>nil)do begin
      writeln('codigo de preoducto');
      writeln(v[i]^.dato.codigo);
      writeln('codigo de rubro');
      writeln(v[i]^.dato.codigoRubro);
      v[i]:=v[i]^.sig;
    end;
  end;
end;

procedure generarVector(ve:lista ;var v:vectorC;var dimL:integer);
begin
  while (ve <> nil)and(dimL < dimF)do begin
    dimL:=dimL + 1;
    v[dimL]:=ve^.dato;
    ve:=ve^.sig;
  end;
end;


procedure ordenarVector (var v: vectorC; dimL: integer);

var i, j, pos: rangoP; item: producto;	
		
begin
 for i:= 1 to dimL - 1 do 
 begin {busca el mínimo y guarda en pos la posición}
   pos := i;
   for j := i+1 to dimL do 
        if (v[j].precio < v[pos].precio) then pos:=j;

   {intercambia v[i] y v[pos]}
   item := v[pos];   
   v[pos] := v[i];   
   v[i] := item;
 end;
end;

procedure imprimirVector(v:vectorC;dimL:integer);
var i:integer;
begin
  writeln('precios de cada posicion del rubro 3');
  for i := 1 to dimL do begin
    writeln(i,'.');
    writeln(v[i].precio);
    writeln('--------');
  end;
end;

procedure calcularPromedio(v:vectorC;dimL:integer);
var i,cantProTotal:integer; prom,preciototal:real;
begin
  cantProTotal:=0;
  preciototal:=0;
  for i:= 1 to dimL do begin
    cantPrototal:=cantPrototal+1;
    preciototal:=preciototal + v[i].precio;
  end;
  prom:=preciototal/cantPrototal;
  writeln('promedio');
  writeln(prom);
end;

var
  
  Rubros:vectorRubros;
  dimL:integer;
  vector:vectorC;
  
Begin

  dimL:=0;
  cargarDatosR(Rubros);
  imprimirCodigos(Rubros);
  
  generarVector(Rubros[3],vector,dimL);
  ordenarVector(vector,dimL);
  imprimirVector(vector,dimL);
  
  calcularPromedio(vector,dimL);
end.

program ej3p1; 
type
  rangoG=1..8;
  pelicula=record
    codigo:integer;
    genero:rangoG;
    puntaje:real;
  end;
  
  lista = ^nodo;
  nodo = record
    dato:pelicula;
    sig:lista;
  end;
  
  
  vector = array [rangoG] of lista;
  
  vectorContador = array [rangoG] of integer;
  
  
procedure inicializar(var v:vector);
var i:integer;
begin
  for i := 1 to 8 do begin
    v[i]:=nil;
  end;
end;
   
procedure leerPelicula(var p:pelicula);
begin
  writeln('ingrese cod de pelicula: ');
  readln(p.codigo);
  if(p.codigo <> -1)then begin
    writeln('ingrese genero: ');
    readln(p.genero);
    writeln('ingrese puntaje: ');
    readln(p.puntaje);
  end;
end;

procedure agregarAlFinal(var L:lista; p:pelicula; var ult:lista);
var nue:lista;
begin
  new(nue);
  nue^.dato:=p;
  nue^.sig:=nil;
  if(L=nil)then
    L:=nue
  else
    ult^.sig:=nue;
  ult:=nue;
end;

procedure cargarDatos(var v:vector;var ult:lista);
var
  p:pelicula;
begin
  inicializar(v);
  leerPelicula(p);
  while(p.codigo <> -1)do
    begin
      agregarAlFinal(v[p.genero],p,ult);
      leerPelicula(p);
    end;
end;

function maxCodigo(L:lista):integer;
var max:real;codmax:integer;
begin
  codmax:=-1;
  max:=-1;
  while(L <> nil)do begin
    if(L^.dato.puntaje > max)then
      codmax:=L^.dato.codigo;
      max:=L^.dato.puntaje;
    L:=L^.sig;
  end;
  maxCodigo:=codmax;
   
end;

procedure obtenerMaximos(pelis:vector;var vecMax:vectorContador);
var
  i:rangoG;
begin
  for i := 1 to 8 do
     vecMax[i] := maxCodigo(pelis[i]);
end;

procedure seleccion(var v:vectorContador);
var i, j, pos: rangoG; item: integer;	
		
begin
 for i:= 1 to 8 do 
 begin {busca el mínimo y guarda en pos la posición}
   pos := i;
   for j := i+1 to 8 do 
        if (v[j]< v[pos]) then pos:=j;

   {intercambia v[i] y v[pos]}
   item := v[pos];   
   v[pos] := v[i];   
   v[i] := item;
 end;
end;


procedure obtenerMayorYMenor(ve:vectorContador);
  begin
      writeln('menor: ');
      writeln(ve[1]);
      writeln('mayor: ');
      writeln(ve[8]);
  end;


var
  peliculas:vector;
  vectorM:vectorContador;
  ult:lista;
  
Begin
  ult:=nil;
  cargarDatos(peliculas,ult);
  obtenerMaximos(peliculas,vectorM);
  seleccion(vectorM);
  obtenerMayorYMenor(vectorM);
end.


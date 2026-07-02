program ej23;
const
  dimF=4;
type
  rango=1..4;
  envio=record
    codigoEnvio:integer;
    tipoEnvio:rango;
    dniEmisor:integer;
    dniReceptor:integer;
    peso:real;
  end;
  
  regArbol=record
    codigoEnvio:integer;
    dniEmisor:integer;
    dniReceptor:integer;
    peso:real;
  end;
  
  arbol=^nodo;
  nodo=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;
  
  vector=array[rango] of arbol;
  
procedure leerEnvio(var e:envio);
begin
  e.codigoEnvio:=random(20);
  if(e.codigoEnvio <> 0)then begin
    e.tipoEnvio:=random(3)+1;
    e.dniEmisor:=random(5);
    e.dniReceptor:=random(1000);
    e.peso:=random(100)*1.5;
  end;
end;

procedure imprimirRegistro(e:envio);
begin 
  writeln('codigo envio: ',e.codigoEnvio ,' tipo envio: ', e.tipoEnvio, ' dni emisor: ', e.dniEmisor, ' dni receptor: ', e.dniReceptor, ' peso: ',  e.peso:2:2);
end;

procedure convertirRegistro(var rA:regArbol;e:envio);
begin
  rA.codigoEnvio:=e.codigoEnvio;
  rA.dniEmisor:=e.dniEmisor;
  rA.dniReceptor:= e.dniReceptor;
  rA.peso:=e.peso;
end;
  
procedure inicializarVector(var v:vector);
var i:integer;
begin
  for i:=1 to dimF do begin
    v[i]:=nil;
  end;
end;

procedure cargarArbol(var a:arbol ; rA:regArbol);
begin
  if(a=nil)then begin
    new(a);
    a^.dato:=rA;
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(rA.peso < a^.dato.peso)then
      cargarArbol(a^.hi,rA)
    else
      cargarArbol(a^.hd,rA);
  end;
end;

procedure cargarVector(var v:vector);
var
  e:envio;
  rA:regArbol;
begin
  leerEnvio(e);
  imprimirRegistro(e);
  while(e.codigoEnvio <> 0)do begin
    convertirRegistro(rA,e);
    cargarArbol(v[e.tipoEnvio],rA);
    leerEnvio(e);
    imprimirRegistro(e);
  end;
end;

procedure imprimirRegArbol(rA:regArbol);
begin
   writeln('codigo envio: ',rA.codigoEnvio , ' dni emisor: ', rA.dniEmisor, ' dni receptor: ', rA.dniReceptor, ' peso: ',  rA.peso:2:2);
end;

procedure imprimirArbol(a:arbol);
begin
  if(a<>nil)then begin
    imprimirArbol(a^.hi);
    imprimirRegArbol(a^.dato);
    imprimirArbol(a^.hd);
  end;
end;

procedure imprimirVector(v:vector);
var 
  i:integer;
begin
  for i:=1 to dimF do begin
    writeln(i, '. ');
    imprimirArbol(v[i]);
    writeln();
  end;
end;

function maxEnvio(a:arbol):arbol;
begin
  if(a= nil)then 
    maxEnvio:=nil
  else begin
    if(a^.hd = nil)then
      maxEnvio:=a
    else
      maxEnvio:=maxEnvio(a^.hd);
  end;
end;

procedure contarCant(a:arbol ; dni:integer ; var cant:integer);
begin
  if(a <> nil)then begin
    if(dni = a^.dato.dniEmisor)then
      cant:=cant + 1;
    contarCant(a^.hi,dni,cant);
    contarCant(a^.hd,dni,cant);
  end;    
end;

var
  v:vector;
  tEnvio:rango;
  dni:integer;
  max:arbol;
  cant:integer;
Begin
  randomize;
  inicializarVector(v);
  cargarVector(v);
  writeln('-----------');
  imprimirVector(v);
  writeln('-----------');
  writeln('ingrese un tipo de envio: ');
  readln(tEnvio);
  max:=maxEnvio(v[tEnvio]);
  if(max <> nil)then
    writeln('codigo envio: ',max^.dato.codigoEnvio , ' dni emisor: ', max^.dato.dniEmisor, ' dni receptor: ', max^.dato.dniReceptor, ' peso: ',  max^.dato.peso:2:2)
  else
    writeln('no hay max en esa posicion');
  writeln();
  writeln('ingrese otro tipo de envio: ');
  readln(tEnvio);
  writeln('ingrese un dni emisor: ');
  readln(dni);
  cant:=0;
  contarCant(v[tEnvio],dni,cant);
  writeln('cant paquetes: ', cant);
  
end.

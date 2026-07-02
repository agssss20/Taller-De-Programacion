program ej;
const
  dimF=4;
type
  rango=1..dimF;
  
  paquete=record
    codEnvio:integer;
    tipoEnvio:rango;
    dniEmisor:integer;
    dniReceptor:integer;
    peso:real;
  end;

  
  regArbol=record
    peso:real;
    codEnvio:integer;
    dniEmisor:integer;
    dniReceptor:integer;
  end;
  
  arbol=^nodoArbol;
  nodoArbol=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;
  
  vector = array[rango] of arbol;
 
procedure inicializarVector(var v:vector);
var
  i:integer;
begin
  for i:= 1 to dimF do begin
    v[i]:=nil;
  end;
end;

procedure leerPaquete(var p:paquete);
begin
  p.codEnvio:=random(20);
  if(p.codEnvio <> 0)then begin
    p.tipoEnvio:=random(4)+1;
    p.dniEmisor:=random(20);
    p.dniReceptor:=random(20);
    p.peso:=random(20)*1.5;
  end;
end;

procedure convertirReg(p:paquete ; var rA:regArbol);
begin
  rA.codEnvio:=p.codEnvio;
  rA.dniEmisor:=p.dniEmisor;
  rA.dniReceptor:=p.dniReceptor;
  rA.peso:=p.peso;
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
  p:paquete;
  rA:regArbol;
begin
  leerPaquete(p);
  while(p.codEnvio <> 0)do begin
    convertirReg(p,rA);
    cargarArbol(v[p.tipoEnvio],rA);
    leerPaquete(p);
  end;
end;

function mayorPaquete(a:arbol):arbol;
begin
    if(a=nil)then 
      mayorPaquete:=nil
    else begin
        if(a^.hd=nil)then
          mayorPaquete:=a
        else 
          mayorPaquete:=mayorPaquete(a^.hd); 
      end; 
   end;

procedure cantDni(a:arbol ; dni:integer ; var cant:integer);
begin
  if(a<>nil)then begin
    if(a^.dato.dniEmisor = dni )then
      cant:=cant +1;
    cantDni(a^.hi,dni,cant);
    cantDni(a^.hd,dni,cant);
  end;
end;


procedure imprimirNodo(rA:regArbol);
begin
  writeln('peso : ',rA.peso:2:2,' cod envio: ',rA.codEnvio,' dni emisor: ',rA.dniEmisor,' dni receptor: ',rA.dniReceptor);
end;

procedure imprimirArbol(a:arbol);
begin
  if(a<>nil)then begin
    imprimirArbol(a^.hi);
    imprimirNodo(a^.dato);
    imprimirArbol(a^.hd);
  end;
end;

procedure imprimirVector(v:vector);
var 
  i:integer;
begin
  for i:=1 to dimF do begin
    writeln('------');
    writeln('tipo Envio: ',i);
    imprimirArbol(v[i]);
    writeln('------');
  end;
end;
  
var
  v:vector;
  tipo:rango;
  max:arbol;
  dni,cant:integer;
begin
  randomize;
  inicializarVector(v);
  cargarVector(v);
  writeln('vector');
  imprimirVector(v);
  writeln('ingrese un tipo de envio a buscar :');
  readln(tipo);
  max:=mayorPaquete(v[tipo]);
  if(max<> nil)then
    writeln('peso : ',max^.dato.peso:0:2 ,' cod envio: ',max^.dato.codEnvio,' dni emisor: ',max^.dato.dniEmisor,' dni receptor: ',max^.dato.dniReceptor)
  else 
    writeln('no se encontro');
  cant:=0;
  writeln('ingrese otro tipo de envio a buscar :');
  readln(tipo);
  writeln('ingrese un dni emisor a buscar :');
  readln(dni);
  cantDni(v[tipo],dni,cant);
  writeln('cant: ',cant);
end.


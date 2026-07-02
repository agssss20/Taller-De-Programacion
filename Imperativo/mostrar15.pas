program ej;
const
  dimF=6;
type
 
  rango=1..dimF;

  
  atencion=record
    matricula:integer;
    dni:integer;
    dia:integer;
    diagnostico:rango;
  end;
  
  regLista=record
    letra:char;
    matricula:integer;
    dni:integer;
    dia:integer;
  end;
  
  regArbol=record
    matricula:integer;
    cant:integer;
  end;
  
  lista=^nodo;
  nodo=record
    dato:regLista;
    sig:lista;
  end;
  
  vector= array[rango]of lista;
  
  arbol=^nodoArbol;
  nodoArbol=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;
  
  
procedure inicializarVector(var v:vector);
var 
  i:integer;
begin
  for i:= 1 to dimF do begin
    v[i]:=nil;
  end;
end;

procedure leerAtencion(var at:atencion);
begin
  at.dni:=random(20);
  if(at.dni <> 0)then begin
    at.matricula:=random(20);
    at.dia:=random(31)+1;
    at.diagnostico:=random(6)+1;
  end;
end;

procedure convertirRegistro(at:atencion ; var rL:regLista);
begin
  rL.dia:=at.dia;
  rL.matricula:=at.matricula;
  rL.dni:=at.dni;
  
end;

procedure insertarArbol(var a:arbol ; matri:integer);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.matricula:=matri;
    a^.dato.cant:=1;
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(a^.dato.matricula = matri)then
      a^.dato.cant:=a^.dato.cant + 1
    else begin
      if(a^.dato.matricula > matri)then
        insertarArbol(a^.hi,matri)
      else
        insertarArbol(a^.hd,matri);
    end;
  end;
end;

procedure agregarAdelante(var l:lista ; rL:regLista);
var
  nue:lista;
begin
  new(nue);
  nue^.dato:=rL;
  nue^.sig:=l;
  l:=nue;
end;


procedure cargarDatos(var a:arbol ; var v:vector);
var
  at:atencion;
  rL:regLista;
begin
  leerAtencion(at);
  while(at.dni <> 0)do begin
    convertirRegistro(at,rL);
    insertarArbol(a,at.matricula);
    agregarAdelante(v[at.diagnostico],rL);
    leerAtencion(at);
  end;
end;

procedure imprimirNodo(rA:regArbol);
begin
  writeln('matricula: ',rA.matricula , ' cantidad atenciones: ', rA.cant);
end;

procedure imprimirArbol(a:arbol);
begin
  if(a<>nil)then begin
    imprimirArbol(a^.hi);
    imprimirNodo(a^.dato);
    imprimirArbol(a^.hd);
  end;
end;

procedure imprimirLista(l:lista);
begin
  writeln(' matricula: ',l^.dato.matricula,' dni: ',l^.dato.dni,' dia: ',l^.dato.dni);
end;

procedure imprimirVector(v:vector);
var
  i:integer;
begin
  for i:=1 to dimF do begin
    writeln('diagnostico : ',i,'. ');
    imprimirLista(v[i]);
  end;
end;

var
  a:arbol;
  v:vector;
begin
  randomize;
  inicializarVector(v);
  a:=nil;
  cargarDatos(a,v);
  writeln('arbol: ');
  imprimirArbol(a);
  writeln('vector: ');
  imprimirVector(v);
end.

program ej2000;
const
  dimF=8;
type
  rango=1..dimF;
  
  vector=array[rango] of integer;
  
  artesania=record
    numeroArtesania:integer;
    dni:integer;
    codigoMaterial:rango;
  end;
  
  artesania2=record
    numeroArtesania:integer;
    codigoMaterial:rango;
  end;
  
  
  lista=^nodo;
  nodo=record
    dato:artesania2;
    sig:lista
  end;
  
  regArbol=record
    dni:integer;
    l:lista;
  end;
  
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
  for i:=1 to dimF do begin
    v[i]:=0;
  end;
end;

  
  
procedure leerArtesania(var art:artesania);
begin
  art.dni:=random(10);
  if(art.dni <> 0)then begin
    art.numeroArtesania:=random(20);
    art.codigoMaterial:=random(7)+1;
  end;
end;
  
procedure convertirReg(var art2:artesania2 ; art:artesania);
begin
  art2.numeroArtesania:=art.numeroArtesania;
  art2.codigoMaterial:=art.codigoMaterial;
end;

procedure agregarAdelante(var L:lista;art2:artesania2);
var
  nue:lista;
begin
  new(nue);
  nue^.dato:=art2;
  nue^.sig:=L;
  L:=nue;
end;

procedure insertarValores(var a:arbol ; art2:artesania2 ; dni:integer);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.dni:=dni;
    a^.dato.l:=nil;
    agregarAdelante(a^.dato.l,art2);
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(a^.dato.dni = dni)then
      agregarAdelante(a^.dato.l,art2)
    else begin
      if(a^.dato.dni > dni)then
        insertarValores(a^.hi,art2,dni)
      else
        insertarValores(a^.hd,art2,dni);
    end;
  end;
end;
  
procedure cargarArbol(var a:arbol);
var
  art:artesania;
  art2:artesania2;
begin
  leerArtesania(art);
  while(art.dni<>0)do begin
    convertirReg(art2,art);
    insertarValores(a,art2,art.dni);
    leerArtesania(art);
  end;
  
end;
  
procedure imprimirLista(L:lista);
begin
  while(L<>nil)do begin
     writeln(' numero artesania: ',L^.dato.numeroArtesania, ' codigo material: ', L^.dato.codigoMaterial);
     L:=L^.sig;
  end;
end;
  
procedure imprimirNodo(rA:regArbol);
begin 
  writeln('dni: ', rA.dni, ' lista: ') ;
  imprimirLista(rA.l);
end;


procedure imprimirArbol(a:arbol);
begin
  if(a<>nil)then begin
    imprimirArbol(a^.hi);
    imprimirNodo(a^.dato);
    imprimirArbol(a^.hd);
  end;
end;
  
procedure cargarVector(a:arbol ; var v:vector);
begin
  if(a<>nil)then begin
    while(a^.dato.l <> nil)do begin
       v[a^.dato.l^.dato.codigoMaterial]:=v[a^.dato.l^.dato.codigoMaterial] + 1;
       a^.dato.l:= a^.dato.l^.sig;
    end;
    cargarVector(a^.hi,v);
    cargarVector(a^.hd,v);
  end;
end;
  
procedure imprimirVector(v:vector);
var
  i:integer;
begin
  for i:=1 to 2 do begin
    writeln('--------------');
  end;
  for i:=1 to dimF do begin
    writeln(i,'. ',v[i]);
  end;
  for i:=1 to 2 do begin
    writeln('--------------');
  end;
end;

procedure contarDnis(a:arbol ; dni:integer ; var cant:integer);
begin
  if(a<>nil)then begin
    contarDnis(a^.hi,dni,cant);
    if(a^.dato.dni < dni)then 
       cant:=cant+1;
    contarDnis(a^.hd,dni,cant);
  end;
end;


procedure ordenarVector(var v:vector);
var
  i,j,pos:rango;
  item:integer;
begin
  for i:=1 to dimF-1 do begin
    pos:=i;
    for j:= i+1 to dimF do begin
      if(v[j] < v[pos])then
        pos:=j;
    end;
    
    item:=v[pos];
    v[pos]:=v[i];
    v[i]:=item;
  end;
end;

  
var
  a:arbol;
  v:vector;
  dni:integer;
  cant:integer;
Begin
  randomize;
  cant:=0;
  inicializarVector(v);
  a:=nil;
  cargarArbol(a);
  imprimirArbol(a);
  cargarVector(a,v);
  writeln('vector: ');
  imprimirVector(v);
  writeln();
  writeln('ingrese un dni: ');
  readln(dni);
  contarDnis(a,dni,cant);
  writeln('cantidad dnis: ', cant);
  ordenarVector(v);
  imprimirVector(v);
  writeln();
  writeln('el maximo del vector es: ', v[8]);
end.


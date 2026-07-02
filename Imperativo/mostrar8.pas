program ej;
const
  dimF=7;
type
  rango=1..dimF;
  regVector=record
    cantidad:integer;
    codGenero:rango;
  end;
  
  vector=array [rango] of regVector;
  
  libro=record
    isbn:integer;
    codAutor:integer;
    codGenero:rango;
  end;
  

  
  regLista=record
    isbn:integer;
    codGenero:integer;
  end;
  
  lista=^nodo;
  nodo=record
    dato:regLista;
    sig:lista;
  end;
  
  regArbol=record
    codAutor:integer;
    l:lista;
  end;

  arbol=^nodoArbol;
  nodoArbol=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;

procedure leerLibro(var li:libro);
begin
  li.isbn:=random(20);
  if(li.isbn<>0)then begin
    li.codAutor:=random(50);
    li.codGenero:=random(7)+1;
  end;
end;

procedure convertirReg(var rL:regLista ; li:libro);
begin
  rL.isbn:=li.isbn;
  rL.codGenero:=li.codGenero;
end;

procedure agregarAdelante(var L:lista ; rL:regLista);
var
  nue:lista;
begin
  new(nue);
  nue^.dato:=rL;
  nue^.sig:=L;
  L:=nue;
end;

procedure insertarValores(var a:arbol ; rL:regLista ; cod:integer);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.codAutor:=cod;
    a^.dato.l:=nil;
    agregarAdelante(a^.dato.l,rL);
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(a^.dato.codAutor = cod)then
      agregarAdelante(a^.dato.l,rL)
    else begin
      if(a^.dato.codAutor > cod)then
        insertarValores(a^.hi,rL,cod)
      else
        insertarValores(a^.hd,rL,cod);
    end;
  end;
end;

procedure cargarArbol(var a:arbol);
var
  rL:reglista;
  li:libro;
begin
  leerLibro(li);
  while(li.isbn <> 0)do begin
    convertirReg(rL,li);
    insertarValores(a,rL,li.codAutor);
    leerLibro(li);
  end;
end;

procedure imprimirLista(L:lista);
begin
  while(L<>nil)do begin
    writeln('isbn: ', L^.dato.isbn ,' cod Genero: ', L^.dato.codGenero);
    L:=L^.sig;
  end;
end;

procedure imprimirNodo(rA:regArbol);
begin
  writeln('cod autor: ', rA.codAutor,' lista: ');
  imprimirLista(rA.l);
  writeln();
end;

procedure imprimirArbol(a:arbol);
begin
  if(a<>nil)then begin
    imprimirArbol(a^.hi);
    imprimirNodo(a^.dato);
    imprimirArbol(a^.hd);
  end;
end;

procedure inicializarVector(var v:vector);
var
  i:integer;
begin
  for i:=1 to dimF do begin
    v[i].cantidad:=0;
    v[i].codGenero:=i;
  end;
end;

procedure recorrerLista( l:lista; var v:vector);
begin
  while(l <> nil)do begin
      v[l^.dato.codGenero].cantidad:=v[l^.dato.codGenero].cantidad + 1;
      l:=l^.sig;
  end;
end;

procedure cargarVector(a:arbol ; var v:vector);
begin
  if(a<>nil)then begin
	recorrerLista(a^.dato.l,v);
    cargarVector(a^.hi,v);
    cargarVector(a^.hd,v);
  end;
end;

procedure imprimirVector(v:vector);
var
  i:integer;
begin
  writeln('-------');
  for i:=1 to dimF do begin
  writeln();
  writeln(i,'. ',' cod genero: ' ,v[i].codGenero ,' cant: ', v[i].cantidad);
  writeln();
  end;
  writeln('-------');
end;

procedure ordenarVector(var v:vector);
var i, j, pos: rango; item: regVector;	
		
begin
 for i:= 1 to dimF-1 do 
 begin {busca el mínimo y guarda en pos la posición}
   pos := i;
   for j := i+1 to dimF do 
        if (v[j].cantidad > v[pos].cantidad) then pos:=j;

   {intercambia v[i] y v[pos]}
   item := v[pos];   
   v[pos] := v[i];   
   v[i] := item;
 end;
end;

procedure recorrerLista2(l:lista ; var cant:integer);
begin
   while(l <> nil)do begin
        cant:=cant+1;
        l:=l^.sig;
      end;
end;


procedure cantCods(a:arbol ; cod1:integer ; cod2 :integer ; var cant:integer);
begin
  if(a<>nil)then begin
  
    if(a^.dato.codAutor >= cod1)and(a^.dato.codAutor <= cod2)then begin
	if (a^.dato.l <> nil) then
      recorrerLista2(a^.dato.l,cant);
      cantCods(a^.hi,cod1,cod2,cant);
      cantCods(a^.hd,cod1,cod2,cant);
    end
    else begin
       if(a^.dato.codAutor < cod1)then 
         cantCods(a^.hd,cod1,cod2,cant)
       else
         cantCods(a^.hi,cod1,cod2,cant);
    end;
   end;
end;

var
  a:arbol;
  v:vector;
  cant:integer;
  cod1,cod2:integer;
begin
  randomize;
  a:=nil;
  cargarArbol(a);
  writeln('arbol: ');
  imprimirArbol(a);
  inicializarVector(v);
  cargarVector(a,v);
  writeln('vector: ');
  imprimirVector(v);
  ordenarVector(v);
  writeln('vector ordenado: ');
  imprimirVector(v);
  writeln('mayor del vector: ', v[1].cantidad , ' del genero: ', v[1].codGenero);
  writeln('ingrese un cod: ');
  readln(cod1);
  writeln('ingrese un cod: ');
  readln(cod2);
  cant:=0;
  if(cod1 > cod2)then
   cantCods(a,cod2,cod1,cant)
  else
    cantCods(a,cod1,cod2,cant);
  writeln('cant: ', cant)
end.

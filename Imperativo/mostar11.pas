program ej;
type
  libro=record
    numPrestamo:integer;
    isbn:integer;
    codSocio:integer;
  end;
  
  regLista=record
    codSocio:integer;
    cant:integer;
  end;
  
  lista=^nodo;
  nodo=record
    dato:regLista;
    sig:lista;
  end;
  
  regArbol=record
     isbn:integer;
     cant:integer;
  end;

  arbol=^nodoArbol;
  nodoArbol=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;
  
procedure leerLibro(var l:libro);
begin
  l.codSocio:=random(20);
  if(l.codSocio <> 0)then begin
    l.isbn:=random(20);
    l.numPrestamo:=random(20);
  end;
end;

procedure insertarOrdenado(var l:lista ; rL:regLista);
var 
  nue,ant,act:lista;
begin
    new(nue);
    nue^.dato:=rL;
    act:=l;
    ant:=l;
    while(act <> nil)and(rL.cant > act^.dato.cant)do begin
      ant:=act;
      act:=act^.sig;
    end;
    if(act=ant)then
      l:=nue
    else
      ant^.sig:=nue;
    nue^.sig:=act;
end;

procedure cargarLista(var l:lista ; var rL:regLista ; li:libro);
var
  aux:lista;
begin
  aux:=l;
  while(aux<>nil)and(aux^.dato.codSocio <> li.codSocio)do begin
    aux:=aux^.sig;
  end;
  if(aux <> nil)then
    aux^.dato.cant:=aux^.dato.cant+1
  else begin
    rL.codSocio:=li.codSocio;
    rL.cant:=1;
    insertarOrdenado(l,rL);
  end;
end;

procedure insertarValores(var a:arbol ; isbn:integer);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.isbn:=isbn;
    a^.dato.cant:=1;
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(a^.dato.isbn = isbn)then
      a^.dato.cant:=a^.dato.cant+1
    else begin
      if(a^.dato.isbn > isbn)then
        insertarValores(a^.hi,isbn)
      else
        insertarValores(a^.hd,isbn);
    end;
  end;
end;

  
procedure cargarDatos(var a:arbol; var l:lista);
var
  rL:regLista;
  li:libro;
begin
  leerLibro(li);
  while(li.codSocio <> 0)do begin
    cargarLista(l,rL,li);
    insertarValores(a,li.isbn);
    leerLibro(li);
  end;
end;

procedure buscarISBN(a:arbol ; isbn:integer ; var cant:integer);
begin
  if(a<>nil)then begin
    if(isbn = a^.dato.isbn)then
      cant:=a^.dato.cant;
    buscarISBN(a^.hi,isbn,cant);
    buscarISBN(a^.hd,isbn,cant);
  end;
end;

procedure cantSocios(l:lista ; valor:integer; var cant:integer);
begin 
  if(l<>nil)then begin
    if(l^.dato.cant > valor)then 
      cant:=cant+1;
    cantSocios(l^.sig,valor,cant);
  end;
end;

procedure imprimirLista(l:lista);
begin
  while(l<>nil)do begin
    writeln('cod socio: ' , l^.dato.codSocio, ' cant: ', l^.dato.cant);
    l:=l^.sig;
  end;
end;

procedure imprimirNodo(rA:regArbol);
begin
  writeln('isbn ', rA.isbn,' cant ', rA.cant);
end;

procedure imprimirArbol(a:arbol);
begin
  if(a<>nil)then begin
    imprimirArbol(a^.hi);
    imprimirNodo(a^.dato);
    imprimirArbol(a^.hd)
  end;
end;

var
  a:arbol;
  lis:lista;
  isbn,cant,valor:integer;
Begin
  randomize;
  lis:=nil;
  a:=nil;
  cargarDatos(a,lis);
  writeln('arbol: ');
  imprimirArbol(a);
  writeln('lista: ');
  imprimirLista(lis);
  cant:=0;
  writeln('ingrese isbn a buscar: ');
  readln(isbn);
  buscarISBN(a,isbn,cant);
  if(cant<>0)then
    writeln('la cantidad de prestamos con isbn ',isbn,' es: ',cant)
  else
    writeln('no hay nada');
  cant:=0;
  writeln('ingrese valor a buscar: ');
  readln(valor);
  cantSocios(lis,valor,cant);
  if(cant<>0)then
    writeln('la cantidad de socios con cant prestamos mayor al valor ', valor, ' es : ', cant)
  else
    writeln('no hay nada');
end.

program ej;
type
  libro=record
    numPrestamo:integer;
    isbn:integer;
    codSocio:integer;
  end;
  
  regArbol=record
    isbn:integer;
    cant:integer;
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
  
  arbol=^nodoArbol;
  nodoArbol=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;
  
  
procedure leerLibro(var l:libro);
begin
  writeln('ingrese cod socio: ');
  readln(l.codSocio);
  if(l.codSocio <>0 )then begin
    writeln('ingrese num prestamo: ');
    readln(l.numPrestamo);
    writeln('ingrese isbn: ');
    readln(l.isbn);
  end;
end;


procedure insertarOrdenado(var l:lista ; rL:regLista);{hice un insertar ordenado ya que despues 
al buscar valores mayores al ingresado en el c se parara de buscar al estar la lista ordenada por cantidad de prestamos}
var
  nue,ant,act:lista;
begin
  new(nue);
  nue^.dato:=rL;
  ant:=l;
  act:=l;
  while(act <> nil)and(act^.dato.cant > rL.cant)do begin{ordenado de mayor a menor}
    ant:=act;
    act:=act^.sig;
  end;
  if(act=ant)then
    l:=nue
  else
    ant^.sig:=nue;
  nue^.sig:=act;
end;

procedure cargarLista(var l:lista ; var rL:regLista ; cod:integer);
var
  aux:lista;
begin
  aux:=l;
  while(aux<>nil)and(aux^.dato.codSocio <> cod)do begin
    aux:=aux^.sig;
  end;
  if(aux <> nil)then
    aux^.dato.cant:=aux^.dato.cant+1
  else begin
    rL.codSocio:=cod;
    rL.cant:=1;
    insertarOrdenado(l,rL);
  end;
end;
  
procedure cargarArbol(var a:arbol ; isbn:integer);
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
        cargarArbol(a^.hi,isbn)
      else
        cargarArbol(a^.hd,isbn);
    end;
  end;
end; 
 
procedure cargarDatos(var a:arbol ; var l:lista);
var
  li:libro;
  rL:regLista;
begin
  leerLibro(li);
  while(li.codSocio <> 0)do begin
    cargarLista(l,rL,li.codSocio);
    cargarArbol(a,li.isbn);
    leerLibro(li);
  end;
end;


procedure cantIsbn(a:arbol ; isbn:integer ; var cant:integer);
begin
  if(a<>nil)then begin
    if(a^.dato.isbn = isbn)then 
      cant:=a^.dato.cant
    else begin
      if(a^.dato.isbn > isbn)then
        cantIsbn(a^.hi,isbn,cant)
      else
        cantIsbn(a^.hd,isbn,cant);
    end;
  end;
end;
  
  
procedure cantSuperior(l:lista ; valor:integer ; var cant:integer);
begin
  if(l<>nil)then begin
    if(l^.dato.cant > valor)then begin
      cant:=cant + l^.dato.cant ;
      cantSuperior(l^.sig,valor,cant);
    end;
  end;
end;


procedure imprimirNodo(rA:regArbol);
begin
  writeln('isbn: ',rA.isbn ,  ' cant prestamos: ' , rA.cant);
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
  while(l<>nil)do begin
    writeln('cod socio: ' , l^.dato.codSocio , ' cant prestamos: ', l^.dato.cant);
    l:=l^.sig;
  end;
end;


var
  a:arbol;
  lis:lista;
  cant,isbn,valor:integer;
begin
  a:=nil;
  lis:=nil;
  cargarDatos(a,lis);
  writeln('arbol: ');
  imprimirArbol(a);
  writeln('lista: ');
  imprimirLista(lis);
  writeln('ingrese un isbn a buscar: ');
  readln(isbn);
  cant:=0;
  cantIsbn(a,isbn,cant);
  if(cant <> 0)then
    writeln('este isbn ',isbn,' tiene: ' ,cant)
  else
    writeln('no existe el isbn');
  writeln('ingrese un valor a buscar');
  readln(valor);
  cant:=0;
  cantSuperior(lis,valor,cant);
  if(cant <> 0)then
    writeln('cant de prestamos que superan a: ',valor,' : ',cant)
  else
    writeln('no hay nada');
end.

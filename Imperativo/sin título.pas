program ejexa;
type
  libro=record
    ISBN:integer;
    codigoAutor:integer;
    anoEdicion:integer;
    codigoGenero:integer;
  end;

  lista=^nodo;
  nodo=record 
    dato:libro;
    sig:lista;
  end;

  regArbol=record
    codigoAutor:integer;
    l:lista;
  end;

  arbol=^nodoArbol;
  nodoArbol=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;

  libro2=record 
    codigoAutor:integer;
    cantidadLibros:integer;
  end;

  lista2=^nodo2;
  nodo2=record 
    dato:libro2;
    sig:lista2;
  end;

procedure leerLibro(var L:libro);
begin
  L.ISBN:=random(50);
  if(L.ISBN <> 0)then begin
    L.codigoAutor:=random(50);
    L.anoEdicion:=random(50);
    L.codigoGenero:=random(50);
  end;
end;

procedure agregarAdelante(var L:lista; li:libro);
var 
  nue:lista;
begin
  new(nue);
  nue^.dato:=li;
  nue^.sig:=L;
  L:=nue;
end;


procedure ingresarInfo(var a:arbol; l:libro;cod:integer);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.codigoAutor:=cod;
    a^.dato.l:=nil;
    agregarAdelante( a^.dato.l,l);
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(cod = a^.dato.codigoAutor)then
      agregarAdelante(a^.dato.l , l)
    else
      if(cod < a^.dato.codigoAutor)then  
        ingresarInfo(a^.hi , l,cod)
      else 
        ingresarInfo(a^.hd , l,cod);
  end;
end;


procedure cargarArbol(var a:arbol);
var
  li:libro;
begin
  leerLibro(li);
  while(li.codigoAutor <> 0)do begin
    ingresarInfo(a,li,li.codigoAutor);
    leerLibro(li);
  end;
end;

procedure imprimirLista(l:lista);
begin
  while(l<>nil)do begin
    writeln('ISBN: ', l^.dato.ISBN, ' codigoAutor: ', l^.dato.codigoAutor, ' anoEdicion: ', l^.dato.anoEdicion, ' codigo genero: ', l^.dato.codigoGenero);
    l:=l^.sig;
  end;
end;

procedure imprimirNodo(r:regArbol);
begin
  writeln('codigo autor:', r.codigoAutor , ' lista:');
  imprimirLista(r.l);
  writeln();
end;


procedure imprimirArbol(a:arbol);
begin
  if(a<>nil)then begin
    imprimirArbol(a^.HI);
    imprimirNodo(a^.dato);
    imprimirArbol(a^.HD);
  end;
end;

procedure imprimirLista2(L:lista2);
begin
  while(L<>nil)do begin
    writeln('cod autor:  ', L^.dato.codigoAutor, ' cantidad libros: ', L^.dato.cantidadLibros);
    L:=L^.sig;
  end;
end;


procedure agregarAdelante2(var L:lista2 ; li:libro2);
var 
  nue:lista2;
begin
  new(nue);
  nue^.dato:=li;
  nue^.sig:=L;
  L:=nue;
end;

procedure darLista(a:arbol;var l:lista2 ; cod:integer);
var li:libro2;
begin
  li.cantidadLibros:=0;
  if(a <> nil)then begin
    li.codigoAutor:= a^.dato.codigoAutor;
    if(cod < a^.dato.codigoAutor)then begin
      while(a^.dato.l <> nil)do begin
          li.cantidadLibros:=li.cantidadLibros + 1;
          a^.dato.l:=a^.dato.l^.sig;
      end;
      agregarAdelante2(l,li);
    end;
    darLista(a^.hi,l,cod);
    darLista(a^.hd,l,cod);
  end;
end;

procedure devolverMax(l:lista2 ; var cantMax:integer; var codAutor:integer);
begin
  while(l <> nil)do begin
    if(l^.dato.cantidadLibros > cantMax)then begin
      cantMax:=l^.dato.cantidadLibros;
      codAutor:=l^.dato.codigoAutor;
    end;
    l:=l^.sig;
  end;
end;


var
  a:arbol;
  cod,cantMax,codAutor:integer;
  lis:lista2;
begin
  randomize;
  a:=nil;
  lis:=nil;
  cargarArbol(a);
  imprimirArbol(a);
  writeln('ingrese un codigo: ');
  readln(cod);
  darLista(a,lis,cod);
  imprimirLista2(lis);
  cantMax:=-1;
  devolverMax(lis,cantMax,codAutor);
  if(cantMax <> -1)then
    writeln('cantMax: ',cantMax,' cod autor: ', codAutor);
end.

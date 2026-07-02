p program ej;
type

  rango=1..12;

  compra=record
    codVideo:integer;
    codCliente:integer;
    mes:rango;
  end;
 

  regLista=record
    codCliente:integer;
    mes:rango;
  end;
  

  lista=^nodo;
  nodo=record
    dato:regLista;
    sig:lista;
  end;
  

  regArbol=record
    codVideo:integer;
    l:lista;
  end;
  
  arbol=^nodoArbol;
  nodoArbol=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;
  
procedure leerCompra(var c:compra);
begin
  c.codCliente:=random(20);
  if(c.codCliente <>0)then begin
    c.codVideo:=random(50);
    c.mes:=random(12)+1;
  end;
end;

procedure convertirReg(var rL:regLista ; c:compra);
begin
  rL.codCliente:=c.codCliente;
  rL.mes:=c.mes;
end;

procedure agregarAdelante(var L:lista; rL:regLista);
var
  nue:lista;
begin
  new(nue);
  nue^.dato:=rL;
  nue^.sig:=L;
  L:=nue;
end;

procedure insertarValores(var a:arbol; rL:regLista;cod:integer);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.codvideo:=cod;
    a^.dato.l:=nil;
    agregarAdelante( a^.dato.l,rL);
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(a^.dato.codVideo = cod)then
      agregarAdelante(a^.dato.l,rL)
    else begin
      if(a^.dato.codVideo > cod)then
        insertarValores(a^.hi,rL,cod)
      else
        insertarValores(a^.hd,rL,cod);
    end;
  end;
end;

procedure cargarArbol(var a:arbol);
var
  rL:regLista;
  c:compra;
begin
  leerCompra(c);
  while(c.codCliente <>0)do begin
    convertirReg(rL,c);
    insertarValores(a,rL,c.codVideo);
    leerCompra(c);
  end;
end;
  
procedure imprimirLista(L:lista);
begin
  while(L<>nil)do begin
    writeln('cod cliente: ', L^.dato.codCliente, ' mes: ', L^.dato.mes);
    L:=L^.sig;
  end;
end;

procedure imprimirNodo(rA:regArbol);
begin
  writeln('cod video: ', rA.codVideo, ' lista: ');
  imprimirLista(rA.l);
  writeln();
end;

procedure imprimirArbol(a:arbol);
begin
  if(a<>nil)then begin
    imprimirArbol(a^.hi);
    imprimirNodo(a^.dato);
    imprimirArbol(a^.hd)
  end;
end;

function devolverLista(a:arbol;cod:integer):lista;
begin
  if(a<>nil)then begin
    if(a^.dato.codVideo = cod)then
      devolverLista:=a^.dato.l
    else begin
      if(a^.dato.codVideo > cod)then
        devolverLista:=devolverLista(a^.hi,cod)
      else
        devolverLista:=devolverLista(a^.hd,cod);
    end;
  end;
end;

procedure buscarMes(L:lista ; mes:rango ; var cant:integer);
begin
  if(L<>nil)then begin
    if(L^.dato.mes = mes)then
      cant:=cant+1;
    buscarMes(L^.sig,mes,cant);
  end;
end;

var
  a:arbol;
  lis,list2:lista;
  cod,cant:integer;
  mes:rango;
Begin
  randomize;
  cargarArbol(a);
  writeln('arbol: ');
  imprimirArbol(a);
  writeln('ingrese un cod de video: ');
  readln(cod);
  writeln('lista: ');
  lis:=devolverLista(a,cod);
  list2:=devolverLista(a,cod);
  if(lis<>nil)then 
    imprimirLista(lis)
  else
    writeln('el cod no existe');
  cant:=0;
  writeln('ingrese un mes: ');
  readln(mes);
  buscarMes(list2,mes,cant);
  writeln('cantidad de clientes ', cant);
end.


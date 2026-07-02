program ej ;
type

  rango=1..31;
  
  compra=record
    codCliente:integer;
    dia:rango;
    cantidad:integer;
    monto:real;
  end;
  
  regLista=record
    dia:rango;
    cantidad:integer;
    monto:real;
  end;
  
  lista=^nodo;
  nodo=record
    dato:regLista;
    sig:lista;
  end;
  
  regArbol=record
    codCliente:integer;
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
  c.cantidad:=random(50);
  if(c.cantidad <> 0)then begin
    c.codCliente:=random(50);
    c.dia:=random(31)+1;
    c.monto:=random(30)*1.5;
  end;
end;

procedure convertirReg(var rL:regLista ; c:compra);
begin
  rL.cantidad:=c.cantidad;
  rL.dia:=c.dia;
  rL.monto:=c.monto;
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

procedure insertarValores(var a:arbol ; rL:regLista ; cod:integer);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.codCliente:=cod;
    a^.dato.l:=nil;
    agregarAdelante(a^.dato.l,rL);
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(a^.dato.codCliente = cod)then 
      agregarAdelante(a^.dato.l,rL)
    else begin
      if(a^.dato.codCliente > cod)then
        insertarValores(a^.hi,rL,cod)
      else
        insertarValores(a^.hd,rL,cod);
    end;
  end;
end;
  
procedure cargarArbol(var a:arbol);
var
  c:compra;
  rL:regLista;
begin
  leerCompra(c);
  while(c.cantidad <> 0)do begin
    convertirReg(rL,c);
    insertarValores(a,rL,c.codCliente);
    leerCompra(c);
  end;
end;

procedure pasarLista(lArbol:lista ; var l:lista);
begin
  if(lArbol <>nil)then
    l:=lArbol;
end;


procedure generarLista(a:arbol;cod:integer;var l:lista);
begin
  if(a<>nil)then begin
    if(a^.dato.codCliente = cod)then
      pasarLista(a^.dato.l,l)
    else begin
      if(a^.dato.codCliente > cod)then
        generarLista(a^.hi,cod,l)
      else
        generarLista(a^.hd,cod,l);
     end;
  end;
end;

procedure compramayor(l:lista ; var max:integer;var montoM:real);
begin
  if(l<>nil)then begin
    if(max < l^.dato.cantidad)then begin
      max:=l^.dato.cantidad;
      montoM:=l^.dato.monto;
    end;
    compramayor(l^.sig,max,montoM);
  end;
end;

procedure imprimirLista(l:lista);
begin
  while(l<>nil)do begin
    writeln('dia: ',L^.dato.dia,' cantidad: ',L^.dato.cantidad,' monto: ' ,L^.dato.monto:2:2);
    l:=l^.sig;
  end;
end;

procedure imprimirNodo(rA:regArbol);
begin
  writeln('cod cliente: ', rA.codCliente, ' lista: ');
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

var
  a:arbol;
  lis:lista;
  cod:integer;
  max:integer;
  montoMayor:real;
Begin
  randomize;
  a:=nil;
  cargarArbol(a);
  writeln('arbol: ');
  imprimirArbol(a);
  writeln('ingrese un cod a buscar: ');
  readln(cod);
  lis:=nil;
  generarLista(a,cod,lis);
  if(lis<>nil)then begin
    writeln('cod: ',cod,' lista: ');
    imprimirLista(lis);
  end
  else
    writeln('no existe el codigo');
  max:=-1;
  compraMayor(lis,max,montoMayor);
  writeln();
  writeln('max cantidad: ',max,' con monto: ',montoMayor:2:2);
end.

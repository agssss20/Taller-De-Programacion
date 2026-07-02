program ej203;
const
    dimF1=31;
    dimF2=12;
type
  rangoD=1..dimF1;
  rangoM=1..dimF2;
  
  regVector=record
    cantidad:integer;
    mes:rangoM
  end;
   
  vector=array [rangoM] of regVector;{lo puse tipo registro ya que al ordenarlo pierdo el mes original con mas cantidad}

  compra=record
    codVideo:integer;
    codCliente:integer;
    dia:rangoD;
    mes:rangoM;
  end;
  
  regLista=record
    codVideo:integer;
    dia:rangoD;
    mes:rangoM;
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
  c.codCliente:=random(40);
  if(c.codCliente <> 0)then begin
    c.codVideo:=random(40);
    c.dia:=random(31)+1;
    c.mes:=random(12)+1;
  end;
end;

procedure convertirReg(var rL:regLista ; c:compra);
begin
  rL.codVideo:=c.codVideo;
  rL.dia:=c.dia;
  rL.mes:=c.mes;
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

procedure insertarValores(var a:arbol  ; rL:regLista ; cod:integer);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.codCliente:=cod;
    a^.dato.l:=nil;
    agregarAdelante( a^.dato.l,rL);
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(a^.dato.codCliente=cod)then
      agregarAdelante( a^.dato.l,rL)
    else begin
      if(a^.dato.codCliente > cod)then
        insertarValores(a^.hi,rL,cod)
      else
        insertarValores(a^.hd,rL,cod)
    end;
  end;
end;

procedure cargarArbol(var a:arbol);
var
  c:compra;
  rL:regLista;
begin
  leerCompra(c);
  while(c.codCliente<>0)do begin
    convertirReg(rL,c);
    insertarValores(a,rL,c.codCliente);
    leerCompra(c);
  end;
end;

procedure inicializarVector(var v:vector);
var 
  i:integer;
begin
  for i:=1 to dimF2 do begin
    v[i].cantidad:=0;
    v[i].mes:=i;
  end;
end;

procedure llenarVector(l:lista;var v:vector);
begin
  while(l<>nil)do begin
    v[l^.dato.mes].cantidad:=v[l^.dato.mes].cantidad + 1;
    l:=l^.sig;
  end;
end;


procedure cargarVector(a:arbol ; var v:vector);
begin
  if(a<>nil)then begin
    llenarVector(a^.dato.l,v);
    cargarVector(a^.hi,v);
    cargarVector(a^.hd,v);
  end;
end;

procedure devolverCliente(lArbol:lista;var l:lista);
begin
   if(lArbol<>nil)then
     l:=lArbol;
end;

procedure retornarCliente(a:arbol ; cod:integer ; var l:lista);
begin
  if(a<>nil)then begin
    if(a^.dato.codCliente = cod)then
      devolverCliente(a^.dato.l,l)
    else begin
      if(a^.dato.codCliente > cod)then
        retornarCliente(a^.hi,cod,l)
      else
        retornarCliente(a^.hd,cod,l);
    end;
  end;
end;

procedure ordenarVector(var v:vector);
var
  i,j,pos:integer;
  item:regVector;
begin
  for i:=1 to dimF2 - 1 do begin
    pos:=i;
    for j:=1+i to dimF2 do begin
      if(v[j].cantidad < v[pos].cantidad)then
        pos:=j;
    end;
    
    item:=v[pos];
    v[pos]:=v[i];
    v[i]:=item;
  end;
end;

procedure imprimirLista(l:lista);
begin
  while(l<>nil)do begin
    writeln('cod video: ', l^.dato.codVideo,' dia: ',l^.dato.dia,' mes: ',l^.dato.mes);
    l:=l^.sig;
  end;
end;

procedure imprimirNodo(rA:regArbol);
begin
  writeln('cod cliente: ',rA.codCliente,' lista: ');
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

procedure imprimirVector(v:vector);
var
  i:integer;
begin
  writeln('----------');
  for i:=1 to dimF2 do begin
    writeln();
    writeln(i,'. ',' cantidad: ',v[i].cantidad,' mes: ',v[i].mes);
    writeln();
  end;
  writeln('--------')
end;


var
  a:arbol;
  v:vector;
  lis:lista;
  cod:integer;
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
  writeln('ingrese un cod cliente a buscar: ');
  readln(cod);
  lis:=nil;
  retornarCliente(a,cod,lis);
  if(lis <> nil)then begin
    writeln('cod cliente: ',cod,' lista: ');
    imprimirLista(lis);
  end
  else
    writeln('no existe cliente');
  writeln();
  ordenarVector(v);
  writeln('vector ordenado: ');
  imprimirVector(v);
  
end.

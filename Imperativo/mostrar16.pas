program ej;
const
  dimF=10;
type
  rango=1..dimF;

  vector=array [rango]of integer;
  
  venta=record
    dni:integer;
    codSucursal:rango;
    numFactura:integer;
    monto:real;
  end;
  
  regLista=record
    monto:real;
    numFactura:integer;
  end;
  
  lista=^nodo;
  nodo=record
    dato:regLista;
    sig:lista;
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

procedure leerVenta(var ve:venta);
begin
  ve.dni:=random(20);
  if(ve.dni <> 0)then begin
    ve.codSucursal:=random(10)+1;
    ve.numFactura:=random(20);
    ve.monto:=random(500)*1.5;
  end;
end;

procedure convertirReg(var rL:regLista ; ve:venta);
begin
  rL.numFactura:=ve.numFactura;
  rL.monto:=ve.monto;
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

procedure insertarValores(var a:arbol ; rL:regLista ; dni:integer);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.l:=nil;
    a^.dato.dni:=dni;
    agregarAdelante(a^.dato.l,rL);
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(a^.dato.dni = dni)then
      agregarAdelante(a^.dato.l,rL)
    else begin
      if(a^.dato.dni > dni)then
        insertarValores(a^.hi,rL,dni)
      else 
        insertarValores(a^.hd,rL,dni);
    end;
  end;
  
end;

procedure cargarDatos(var a:arbol ; var v:vector);
var
  ve:venta;
  rL:regLista;
begin
  leerVenta(ve);
  while(ve.dni <> 0)do begin
    v[ve.codSucursal]:=v[ve.codSucursal] + 1;
    convertirReg(rL,ve);
    insertarValores(a,rL,ve.dni);
    leerVenta(ve);
  end;
end;

procedure imprimirLista(l:lista);
begin
  while(l<>nil)do begin
    writeln('num factura: ',l^.dato.numFactura,' monto: ',l^.dato.monto:2:2);
    l:=l^.sig;
  end;
end;

procedure imprimirNodo(rA:regArbol);
begin
  writeln('dni : ',rA.dni , ' lista: ');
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

procedure imprimirVector(v:vector);
var
  i:integer;
begin
  writeln('--------');
  for i:=1 to dimF do begin
    writeln(i,'. ',v[i]);
  end;
  writeln('---------');
end;

procedure verificarMonto(l:lista ; monto:real ; var cant:integer);
begin
  while(l<>nil)do begin
    if(l^.dato.monto > monto)then
      cant:=cant +1;
    l:=l^.sig;
  end;
end;


procedure cantidadMayor(a:arbol ; monto:real ; dni:integer ; var cant:integer);
begin
  if(a<>nil)then begin
    if(a^.dato.dni = dni )then
      verificarMonto(a^.dato.l,monto,cant)
    else begin
      if(a^.dato.dni > dni )then
        cantidadMayor(a^.hi,monto,dni,cant)
      else
        cantidadMayor(a^.hd,monto,dni,cant);
    end;
  end;
end;
  
{procedure mayorSucursal(v:vector ; pos:integer ; var max:integer ; var sucursal:integer);
begin
  if(pos <= dimF)then begin
    if(v[pos] > max)then begin
      max:=v[pos];
      sucursal:=pos;
    end;
    mayorSucursal(v,pos+1,max,sucursal);  
  end;
end;}

function entreSucursal(v:vector ; pos:integer ; valor:integer):boolean;
begin
  if(pos > dimF)then 
    entreSucursal:=False
  else begin
    if(v[pos]= valor)then
      entreSucursal:=True
    else
      entreSucursal:=entreSucursal(v,pos+1,valor);
   end;
end;
  
var
  a:arbol;
  v:vector;
  monto:real;
  dni,cant:integer;
  {pos,max,maxS:integer;}
  valor,pos:integer;
  encontrado:boolean;
begin
  randomize;
  a:=nil;
  inicializarVector(v);
  cargarDatos(a,v);
  writeln('arbol: ');
  imprimirArbol(a);
  writeln('vector: ');
  imprimirVector(v);
  cant:=0;
  writeln('ingrese un monto: ');
  readln(monto);
  writeln('ingrese un dni a buscar: ');
  readln(dni);
  cantidadMayor(a,monto,dni,cant);
  writeln('cant: ',cant);
  {max:=-1;}
  pos:=1;
  {entreSucursal(v,pos,max,maxS);
  writeln('cod de sucursal mayor: ',maxS);}
  writeln('ingrese un valor a buscar: ');
  readln(valor);
  encontrado:=entreSucursal(v,pos,valor);
  if(encontrado)then
    writeln('existe ')
  else
    writeln('no existe ');
end.

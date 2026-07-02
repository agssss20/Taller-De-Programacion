program ejer2prac3;
type
  rangoFecha=1..31;{puse 1 mes para tener un limite de la fecha} 
  rangoCod=0..100;{lo hice a proposito para tener un limite de codigos a la hora de ejecutar el randomize} 
  
  venta=record
    codP:rangoCod;
    fecha:rangoFecha;
    cantUniV:integer;
  end;
  
  venta2=record
    codP:rangoCod;
    cantUniV:integer;
  end;
  
  
  LVentas=record
    fecha:rangoFecha;
    cantUniV:integer;
  end;
  
  
  lista=^nodo;
  nodo=record
    dato:LVentas;
    sig:lista;
  end;
  
  ventasL=record
    codP:rangoCod;
    l:lista
  end;
  
  arbol=^nodoArbol;
  nodoArbol=record
    dato:venta;
    HI:arbol;
    HD:arbol;
  end;
  
  arbol2=^nodoArbol2;
  nodoArbol2=record
    dato:venta2;
    HI:arbol2;
    HD:arbol2;
  end;
  
  arbol3=^nodoArbol3;
  nodoArbol3=record
    dato:ventasL;
    HI:arbol3;
    HD:arbol3;
  end;
  
  
procedure leerVenta(var v:venta);
begin
  v.codP:=random(101);
  if(v.codP <> 0)then begin
    v.fecha:=random(31)+1;
    v.cantUniV:=random(100)+1;
  end;
end;
  
procedure insertarArbol(var a:arbol ; v:venta );
begin
  if(a=nil)then begin
    new(a);
    a^.dato:=v;
    a^.HI:=nil;
    a^.HD:=nil;
  end
  else begin
    if(v.codP < a^.dato.codP)then
      insertarArbol(a^.HI,v)
    else
      insertarArbol(a^.HD,v);
  end;
end;
  
  
procedure insertarArbol2(var a:arbol2 ; cod:rangoCod ; cantV:integer);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.codP:=cod;
    a^.dato.cantUniV:=cantV;
    a^.HI:=nil;
    a^.HD:=nil;
  end
  else begin
    if(cod = a^.dato.codP)then
      a^.dato.cantUniV:=a^.dato.cantUniV + cantV
    else
    if(cod < a^.dato.codP ) then
      insertarArbol2(a^.HI,cod,cantV)
    else
      insertarArbol2(a^.HD,cod,cantV)
  end;
end;
  
procedure agregarVenta (var L:lista ; fecha:rangoFecha ; cantV:integer);
var aux:lista;
begin
  new(aux);
  aux^.dato.fecha:=fecha;
  aux^.dato.cantUniV:=cantV;
  aux^.sig:=L;
  L:=aux;
end;

procedure agregarArbol3(var a:arbol3 ; v:venta);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.codP:=v.codP;
    a^.dato.l:=nil;
    agregarVenta(a^.dato.l,v.fecha,v.cantUniV);
    a^.HI:=nil;
    a^.HD:=nil;
  end
  else begin
    if(a^.dato.codP = v.codP)then
      agregarVenta(a^.dato.l,v.fecha,v.cantUniV)
    else
      if(v.codP < a^.dato.codP)then
        agregarArbol3(a^.HI,v)
      else
        agregarArbol3(a^.HD,v);
  end;
end;
  
  
procedure cargarArboles(var a:arbol ; var a2:arbol2 ; var a3:arbol3);
var v:venta;
begin
  leerVenta(v);
  while(v.codP <> 0)do begin
    insertarArbol(a,v);
    insertarArbol2(a2,v.codP,v.cantUniV);
    agregarArbol3(a3,v);
    leerVenta(v);
  end;
end;


procedure cantidadFecha(a:arbol ; fecha:rangoFecha ; var cant:integer);
begin
  if(a <> nil)then
  begin
    if(fecha = a^.dato.fecha)then
      cant:=cant + a^.dato.cantUniV;
    cantidadFecha(a^.HI,fecha,cant);
    cantidadFecha(a^.HD,fecha,cant);
  end;
end;


procedure maximasUnidadesVendidas(a:arbol2 ; var maxCod:rangoCod ; var max:integer);
begin
  if(a <> nil)then 
  begin
    if(a^.dato.cantUniV > max)then begin
      max:=a^.dato.cantUniV;
      maxCod:=a^.dato.codP;
    end;
    maximasUnidadesVendidas(a^.HI,maxCod,max);
    maximasUnidadesVendidas(a^.HD,maxCod,max);
  end;
end;

procedure actualizarLista(L:lista ; cod:rangoCod ; var maxCod:rangoCod ; var maxVentas:integer);
var cant:integer;
begin
   cant:=0;
   while(L<>nil)do begin
     cant:=cant + 1 ;
     L:=L^.sig;
   end;
   if(maxVentas < cant)then begin
     maxVentas:=cant;
     maxCod:=cod;
   end;
end;

procedure maximoLista(a:arbol3 ; var maxCod:rangoCod ; var maxVentas:integer);
begin
  if(a<>nil)then 
  begin
    actualizarLista(a^.dato.l,a^.dato.codP,maxCod,maxVentas);
    maximoLista(a^.HI,maxCod,maxVentas);
    maximoLista(a^.HD,maxCod,maxVentas);
  end;
end;

procedure imprimir1(a:arbol);
begin
  if(a<>nil)then
  begin
      imprimir1(a^.HI);
      writeln('codigo: ', a^.dato.codP , ' fecha: ' , a^.dato.fecha, ' cantidad unidades vendidas: ' , a^.dato.cantUniV  );
      imprimir1(a^.HD);
  end;
end;

procedure imprimir2(a:arbol2);
begin
  if(a<>nil)then
  begin
    imprimir2(a^.HI);
    writeln('codigo: ', a^.dato.codP , ' cantidad unidades vendidas: ' , a^.dato.cantUniV  );
    imprimir2(a^.HD);
  end;
end;


procedure imprimirLista(L:lista);
begin
  while(L<>nil)do begin
    writeln('fecha: ' , L^.dato.fecha , ' cantidad unidades vendidas: ' , L^.dato.cantUniV);
    L:=L^.sig;
  end;
end;

procedure imprimirNodo(v:ventasL);
begin
  writeln('codigo : ' , v.codP , ' Lista: ');
  imprimirLista(v.l);
  writeln();
end;


procedure imprimir3(a:arbol3);
begin
  if(a<>nil)then 
  begin
    imprimir3(a^.HI);
    imprimirNodo(a^.dato);
    imprimir3(a^.HD)
  end;
    
end;

var
  arb1:arbol;
  arb2:arbol2;
  arb3:arbol3;
  fecha:rangoFecha;
  cantF,maxV:integer;
  maxC:rangoCod;
Begin
  randomize;
  arb1:=nil;
  arb2:=nil;
  arb3:=nil;
  cargarArboles(arb1,arb2,arb3);
  writeln();
  writeln('arbol 1');
  writeln();
  imprimir1(arb1);
  writeln();
  writeln('arbol 2');
  imprimir2(arb2);
  writeln();
  writeln('arbol 3 ');
  writeln();
  imprimir3(arb3);
  writeln();
  cantF:=0;
  writeln('ingrese un fecha: ');
  readln(fecha);
  cantidadFecha(arb1,fecha,cantF);
  writeln('la cantidad total de productos vendidos en la fecha recibida es:  ' , cantF);
  maxV:=-1;
  maximasUnidadesVendidas(arb2,maxC,maxV);
  writeln('el codigo de producto maximo es : ' , maxC , ' con ' ,maxV , '  unidades vendidas');
  maxV:=-1;
  maximoLista(arb3,maxC,maxV);
  writeln(' el codigo de producto con mayor cantidad de ventas es : ' , maxC , ' con ' , maxV , '  ventas');
  
  
  
  
end.

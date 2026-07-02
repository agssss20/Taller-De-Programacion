program ejex2;
const
  dimF=12;
type
  
  rango=1..dimF;
  
  
  compra=record
    codigoCliente:integer;
    numeroFactura:integer;
    numeroMes:rango;
    monto:real;
  end;
  
  compra2=record
    numeroMes:rango;
    monto:real;
  end;
  
  vector = array [1..dimF] of real;
   
  regArbol=record
    codigoCliente:integer;
    v:vector;
  end;
  
  arbol=^nodoArbol;
  nodoArbol=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;
  
procedure leerCompra(var c:compra);
begin
  c.codigoCliente:=random(10);
  if(c.codigoCliente <> 0)then begin
    c.numeroFactura:=random(10);
    c.numeroMes:=random(12)+1;
    c.monto:=random(100)+15;
  end;
end;



procedure insertarValores(var a:arbol ; c:compra2 ; cod:integer);
var
  i:integer;
begin
  if(a=nil)then begin
    new(a);
    a^.dato.codigoCliente:=cod;
    for i:= 1 to dimF do begin
      a^.dato.v[i]:=0;
    end;
    a^.dato.v[c.numeroMes]:=c.monto;
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
      if(a^.dato.codigoCliente = cod)then
         a^.dato.v[c.numeroMes]:= a^.dato.v[c.numeroMes] + c.monto
      else begin
        if(a^.dato.codigoCliente > cod)then
          insertarValores(a^.hi,c,cod)
        else
          insertarValores(a^.hd,c,cod);
      end;
  end;
end;

procedure cargarArbol(var a:arbol);
var
  c:compra;
  c2:compra2;
begin
  leerCompra(c);
  while(c.codigoCliente <> 0)do begin
    c2.numeroMes:=c.numeroMes;
    c2.monto:=c.monto;
    insertarValores(a,c2,c.codigoCliente);
    leerCompra(c);
  end;
end;


procedure ImprimirVector (v: vector);
var
   i: integer;
begin
     for i:= 1 to dimF do
         write ('----');
     writeln;
     write (' ');
     for i:= 1 to dimF do begin
        writeln('mes: ',i);
        writeln('gasto: ',v[i]:2:2, '  ');
     end;
     writeln;
     for i:= 1 to dimF do
         write ('----');
     writeln;
     writeln;
End;  

procedure imprimirNodo(r:regArbol);
begin
  writeln('cod cliente: ', r.codigoCliente, ' vector:');
  imprimirVector(r.v);
end;

procedure imprimirArbol(a:arbol);
begin
  if(a<>nil)then begin
    imprimirArbol(a^.hi);
    imprimirNodo(a^.dato);
    imprimirArbol(a^.hd);
  end;
end;

procedure encontrarMax(a:arbol ; cod:integer ; var mes:rango ; var max:real);
  
  procedure Maxi(v:vector ; var mes:rango ; var max:real);
  var i:integer;
  begin
    for i:= 1 to dimF do begin
      if(v[i] > max)then begin
        max:=v[i];
        mes:=i;
      end;
    end;
  end;

begin
  if(a <> nil)then begin
    if(a^.dato.codigoCliente = cod)then
      Maxi(a^.dato.v,mes,max)
    else
      if(cod < a^.dato.codigoCliente)then 
        encontrarMax(a^.hi,cod,mes,max)
      else
        encontrarMax(a^.hd,cod,mes,max);
  end;
end;


procedure encontrarClientes(a:arbol ; mes:rango ; var cant:integer);
  
begin
  if(a <> nil)then begin
    if(a^.dato.v[mes] = 0)then begin
      cant:=cant + 1;
    end;
    encontrarClientes(a^.hi,mes,cant);
    encontrarClientes(a^.hd,mes,cant);
  end;
end;


var
  a:arbol;
  codC:integer;
  mes:rango;
  cant:integer;
  max:real;
Begin
  randomize;
  a:=nil;
  cargarArbol(a);
  writeln('carga:');
  imprimirArbol(a);
  max:=-1;
  writeln('ingrese un codigo de cliente a buscar: ');
  readln(codC);
  encontrarMax(a,codC,mes,max);
  if(max = -1)then
    writeln('no hay mes')
  else
    writeln('mes: ',mes,' cod: ',codC , ' con gasto:', max:2:2);
  cant:=0;
  writeln('ingrese mes a buscar: ');
  readln(mes);
  encontrarClientes(a,mes,cant);
  if(cant <> 0)then
    writeln('cant: ',cant,' en mes: ', mes)
  else
    writeln('no hay clientes');
end.


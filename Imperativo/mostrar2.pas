program ex3;
type

  rango=1..31;
  
  envio=record
    codigoCliente:integer;
    dia:rango;
    codigoPostal:integer;
    peso:real;
  end;
  
  regLista=record
    codigoCliente:integer;
    dia:rango;
    peso:real;
  end;
  
  lista=^nodo;
  nodo=record
    dato:regLista;
    sig:lista;
  end;
  
  regArbol=record
    codigoPostal:integer;
    l:lista;
  end;
  
  arbol=^nodoArbol;
  nodoArbol=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;
  
procedure leerEnvio(var e:envio);
begin
  e.codigoCliente:=random(50);
  if(e.codigoCliente <> 0)then begin
    e.dia:=random(30)+1;
    e.codigoPostal:=random(50);
    e.peso:=random(100)*1.5;
  end;
end;

procedure convertirRegistro(e:envio ; var rL:regLista);
begin
  rL.codigoCliente:=e.codigoCliente;
  rL.dia:=e.dia;
  rL.peso:=e.peso;
end;

procedure agregarAdelante(var L:lista ; rL:regLista);
var nue:lista;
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
    a^.dato.l:=nil;
    a^.dato.codigoPostal:=cod;
    agregarAdelante(a^.dato.l,rL);
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(cod = a^.dato.codigoPostal)then
      agregarAdelante(a^.dato.l,rL)
    else begin
      if(cod < a^.dato.codigoPostal)then
        insertarValores(a^.hi,rL,cod)
      else
         insertarValores(a^.hd,rL,cod);
    end;
  end;
end;

procedure cargarArbol(var a:arbol);
var
  e:envio;
  rL:regLista;
begin
  leerEnvio(e);
  while(e.codigoCliente <> 0)do begin
    convertirRegistro(e,rL);
    insertarValores(a,rL,e.codigoPostal);
    leerEnvio(e);
  end;
end;

procedure imprimirLista(L:lista);
begin
  while(L<>nil)do begin
    writeln('codigo cliente: ' , L^.dato.codigoCliente , ' dia: ', L^.dato.dia , ' peso: ', L^.dato.peso:0:2);
    L:=L^.sig;
  end;
end;

procedure imprimirNodo(rA:regArbol);
begin
  writeln('cod postal: ', rA.codigoPostal, ' lista: ');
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

procedure cantidadEnvios(a:arbol ; cod:integer ; var lis:lista);
begin
  if(a<>nil)then begin
    if(a^.dato.codigoPostal = cod)then
       lis:=a^.dato.l
    else begin
      if(a^.dato.codigoPostal > cod)then 
        cantidadEnvios(a^.hi,cod,lis)
      else
        cantidadEnvios(a^.hd,cod,lis);
    end;
  end;
end;

procedure imprimirLista2(l:lista);
begin
  while(L<>nil)do begin
    writeln('cod cliente: ',l^.dato.codigoCliente, ' dia: ', l^.dato.dia , ' peso: ', l^.dato.peso:0:2);
    l:=l^.sig;
  end;
end;

procedure encontrarMinYMax(l:lista ;var min:integer; var max:integer);
 
    procedure minimoRecursivo(L:lista ; var minim:integer ;  var minP:real);
    begin
      if(L <> nil)then begin
        if(minP > L^.dato.peso)then begin
           minP:=L^.dato.peso;
           minim:=L^.dato.codigoCliente;
        end;  
        minimoRecursivo(L^.sig,minim, minP);
      end
    end;
    
    procedure maximoRecursivo(L:lista ;var  max:integer ; var maxP:real);
    begin
       if(L <> nil)then begin
         if(maxP < L^.dato.peso)then begin
           maxP:=L^.dato.peso;
           max:=L^.dato.codigoCliente;
         end;
         maximoRecursivo(L^.sig,max,maxP);
       end
     end;
var 
  minP,maxP:real;
 begin
    maxP:=-1;
    minP:=9999;
    minimoRecursivo(L,min,minP);
    maximoRecursivo(L,max,maxP);
end;   






var
  a:arbol;
  codigoP:integer;
  lis:lista;
  min,max:integer;
Begin
  randomize;
  a:=nil;
  lis:=nil;
  cargarArbol(a);
  imprimirArbol(a);
  writeln('ingrese un cod postal a buscar:');
  readln(codigoP);
  cantidadEnvios(a,codigoP,lis);
  writeln('lista2: ');
  if(lis <> nil)then
    imprimirLista2(lis)
  else
    writeln('no hay envios');
  max:=-1;
  min:=9999;
  encontrarMinYMax(lis,min,max);
  writeln('min cod: ', min);
  writeln('max cod: ', max);
end.

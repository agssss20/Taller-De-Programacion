program ej20;
type 
  paquete=record
    codigoEnvio:integer;
    dniEmisor:integer;
    dniReceptor:integer;
    cantidadObjetos:integer;
    peso:real;
  end;
  
  regPaquete=record
    codigoEnvio:integer;
    dniEmisor:integer;
    dniReceptor:integer;
    cantidadObjetos:integer;
  end;
  
  regArbol=record
    peso:real;
    rP:regPaquete;
  end;
  
  arbol=^nodoArbol;
  nodoArbol=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;
  
  lista=^nodo;
  nodo=record
    dato:regArbol;
    sig:lista;
  end;

procedure leerPaquete(var p:paquete);
begin
  p.codigoEnvio:=random(15);
  if(p.codigoEnvio <> 0)then begin
    p.dniEmisor:=random(5000);
    p.dniReceptor:=random(5000);
    p.cantidadObjetos:=random(50);
    p.peso:=random(500)*1.5;
  end;
end;

procedure convertirReg(var rP:regPaquete ; p:paquete);
begin
    rP.codigoEnvio:=p.codigoEnvio;
    rP.dniEmisor:=p.dniEmisor;
    rP.dniReceptor:=p.dniReceptor;
    rP.cantidadObjetos:=p.cantidadObjetos;
end;


procedure insertarValores(var a:arbol ; rP:regPaquete ; peso:real);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.peso:=peso;
    a^.dato.rP:=rP;
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(peso < a^.dato.peso)then
      insertarValores(a^.hi,rP,peso)
    else
      insertarValores(a^.hd,rP,peso);
  end;
end;

procedure cargarArbol(var a:arbol);
var
  p:paquete;
  regP:regPaquete;
begin
  leerPaquete(p);
  while(p.codigoEnvio <> 0)do begin
    convertirReg(regP,p);
    insertarValores(a,regP,p.peso);
    leerPaquete(p);
  end;
end;

procedure imprimirNodo(rA:regArbol);
begin
  writeln('peso: ', rA.peso:2:2);
  writeln('codigoEnvio: ', rA.rP.codigoEnvio, ' dniEmisor: ', rA.rP.dniEmisor, ' dniReceptor: ', rA.rP.dniReceptor , ' cantidadObjetos: ', rA.rP.cantidadObjetos);
end;

procedure imprimirArbol(a:arbol);
begin
  if(a<>nil)then begin
    imprimirArbol(a^.hi);
    imprimirNodo(a^.dato);
    imprimirArbol(a^.hd);
  end;
end;

procedure agregarAdelante(var L:lista ; rA:regArbol);
var
  nue:lista;
begin
  new(nue);
  nue^.dato:=rA;
  nue^.sig:=L;
  L:=nue;
end;

procedure crearLista(a:arbol ; var L:lista ; v1:real ; v2:real);
begin
  if(a<>nil)then begin
    if(a^.dato.peso > v1) and (a^.dato.peso < v2)then begin
      agregarAdelante(L,a^.dato);
      crearLista(a^.hd,L,v1,v2);
      crearLista(a^.hi,L,v1,v2);
    end
    else begin
      if(a^.dato.peso < v1)then
        crearLista(a^.hd,L,v1,v2)
      else
        crearLista(a^.hi,L,v1,v2);
    end;
  end;
end;

procedure imprimirLista(L:lista);
begin
   while(L<>nil)do begin
     writeln('peso: ', L^.dato.peso:2:2);
     writeln('codigoEnvio: ', L^.dato.rP.codigoEnvio, ' dniEmisor: ', L^.dato.rP.dniEmisor, ' dniReceptor: ', L^.dato.rP.dniReceptor , ' cantidadObjetos: ', L^.dato.rP.cantidadObjetos);
     L:=L^.sig;
   end;
end;

procedure mayorPaquete(a:arbol ; var max:arbol ; var maxO:integer); 
begin
  if(a<>nil)then begin
       if(maxO < a^.dato.rP.cantidadObjetos)then begin
         maxO:=a^.dato.rP.cantidadObjetos;
         max:=a;
       end;
       mayorPaquete(a^.hi,max,maxO);
       mayorPaquete(a^.hd,max,maxO);
   end;
end;






var
  a:arbol;
  lis:lista;
  valor1,valor2:real;
  max:arbol;
  maxO:integer;
Begin
  randomize;
  maxO:=-1;
  max:=nil;
  a:=nil;
  lis:=nil;
  cargarArbol(a);
  imprimirArbol(a);
  writeln('ingrese un peso: ');
  readln(valor1);
  writeln('ingrese otro peso: ');
  readln(valor2);
  if(valor1 > valor2)then
    crearLista(a,lis,valor2,valor1)
  else
    crearLista(a,lis,valor1,valor2);
  writeln('lista: ');
  imprimirLista(lis);
  writeln();
  mayorPaquete(a,max,maxO);
  writeln('max paquete: ');
  if(max <>nil)then begin
    writeln('peso: ', max^.dato.peso:2:2);
    writeln('codigoEnvio: ', max^.dato.rP.codigoEnvio, ' dniEmisor: ', max^.dato.rP.dniEmisor, ' dniReceptor: ', max^.dato.rP.dniReceptor , ' cantidadObjetos: ', max^.dato.rP.cantidadObjetos);
  end
  else
    writeln('no hay max');
end.

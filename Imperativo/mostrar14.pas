program ej;
type
  paquete=record
    codEnvio:integer;
    dniEmisor:integer;
    dniReceptor:integer;
    cantObjetos:integer;
    peso:real;
  end;
  
  regPaquete=record
    codEnvio:integer;
    dniEmisor:integer;
    dniReceptor:integer;
    cantObjetos:integer;
  end;
  
  
  regArbol=record
    peso:real;
    rP:regPaquete
  end;
  
  lista=^nodo;
  nodo=record
    dato:regArbol;
    sig:lista;
  end;
  
  arbol=^nodoArbol;
  nodoArbol=record
    dato:regArbol;
    hi:arbol;
    hd:arbol;
  end;
  
procedure leerPaquete(var p:paquete);
begin
  p.codEnvio:=random(20);
  if(p.codEnvio <> 0)then begin
    p.dniEmisor:=random(50);
    p.dniReceptor:=random(50);
    p.cantObjetos:=random(20);
    p.peso:=random(500)*1.5;
  end;
end;

procedure convertirReg(var rP:regPaquete ; p:paquete);
begin
  rP.codEnvio:=p.codEnvio;
  rP.dniEmisor:=p.dniEmisor;
  rP.dniReceptor:=p.dniReceptor;
  rP.cantObjetos:=p.cantObjetos;
end;

procedure insertarValores(var a:arbol ; rP:regPaquete ; peso:real);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.rP:=rP;
    a^.dato.peso:=peso;
    a^.hi:=nil;
    a^.hd:=nil;
  end
  else begin
    if(a^.dato.peso > peso)then
      insertarValores(a^.hi,rP,peso)
    else
      insertarValores(a^.hd,rP,peso);
  end;
end;
  
procedure cargarArbol(var a:arbol);
var
  p:paquete;
  rP:regPaquete;
begin
  leerPaquete(p);
  while(p.codEnvio <> 0)do begin
    convertirReg(rP,p);
    insertarValores(a,rP,p.peso);
    leerPaquete(p);
  end;
end;

procedure agregarAdelante(var l:lista ; rA:regArbol);
var
  nue:lista;
begin
  new(nue);
  nue^.dato:=rA;
  nue^.sig:=l;
  l:=nue;
end;

procedure cargarLista(a:arbol ; var l:lista ; min:real ; max:real);
begin
   if(a<>nil)then begin
     if(a^.dato.peso > min)and(a^.dato.peso < max)then begin
       agregarAdelante(l,a^.dato);
       cargarLista(a^.hi,l,min,max);
       cargarLista(a^.hd,l,min,max);
     end
     else begin
       if(a^.dato.peso < min)then
         cargarLista(a^.hd,l,min,max)
       else
         cargarLista(a^.hi,l,min,max);
     end;
   end;
end;

procedure mayorPaquete(a:arbol; var max:integer ; var mayor:arbol);
begin
  if(a<>nil)then begin
      if(max < a^.dato.rP.cantObjetos)then begin
        max:=a^.dato.rP.cantObjetos;
        mayor:=a;
      end;
      mayorPaquete(a^.hi,max,mayor);
      mayorPaquete(a^.hd,max,mayor);
  end;
end;

procedure imprimirNodo(rA:regArbol);
begin
  writeln('peso: ',rA.peso:2:2);
  writeln('cod envio: ',rA.rP.codEnvio,' dni emisor: ',rA.rP.dniEmisor, ' dni receptor: ', rA.rP.dniReceptor , ' cant objetos: ',rA.rP.cantObjetos);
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
    writeln('peso: ',l^.dato.peso:2:2,' cod envio: ',l^.dato.rP.codEnvio,' dni emisor: ',l^.dato.rP.dniEmisor, ' dni receptor: ',l^.dato.rP.dniReceptor , ' cant objetos: ',l^.dato.rP.cantObjetos);
    l:=l^.sig;
  end;
end;

var
  a:arbol;
  lis:lista;
  v1,v2:real;
  mayor:arbol;
  max:integer;
begin
  randomize;
  max:=-1;
  a:=nil;
  lis:=nil;
  cargarArbol(a);
  writeln('arbol: ');
  imprimirArbol(a);
  writeln('ingrese un extremo: ');
  readln(v1);
  writeln('ingrese otro extremo: ');
  readln(v2);
  if(v1 > v1)then
    cargarLista(a,lis,v2,v1)
  else
    cargarLista(a,lis,v1,v2);
  writeln('lista: ');
  imprimirLista(lis);
  mayor:=nil;
  mayorPaquete(a,max,mayor);
  writeln();
  writeln('mayor paquete: ');
  if(mayor <> nil)then
    imprimirNodo(mayor^.dato)
  else
    writeln('no hay nada');
end.

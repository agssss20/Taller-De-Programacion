program ejer3prac3;
type
  
  finales=record
    legajo:integer;
    codMat:integer;
    fecha:integer;
    nota:integer;
  end;
  
  registroL=record
    codMat:integer;
    fecha:integer;
    nota:integer;
  end;
  
  lista=^nodo;
  nodo=record
    dato:registroL;
    sig:lista;
  end;
  
  registroA=record
    legajo:integer;
    l:lista;
  end;
  
  arbol=^nodoArbol;
  nodoArbol=record
    dato:registroA;
    HI:arbol;
    HD:arbol;
  end;
  
  registroP=record
    legajo:integer;
    promedio:real;
  end;
  
  listaP=^nodo2;
  nodo2=record
    dato:registroP;
    sig:listaP;
  end;
  
  

procedure leerFinal(var f:finales);
begin
  writeln('ingrese legajo: ');
  readln(f.legajo);
  if(f.legajo <> 0)then begin
    writeln('ingrese codigo de materia: ');
    readln(f.codMat);
    writeln('ingrese fecha: ');
    readln(f.fecha);
    writeln('ingrese nota: ');
    readln(f.nota);
  end;
end;

procedure convertirALista(f:finales ; var LR:registroL);
begin
  LR.codMat:=f.codMat;
  LR.fecha:=f.fecha;
  LR.nota:=f.nota;
end;


procedure agregarAdelante(var L:lista ; RL:registroL);
var nue:lista;
begin
  new(nue);
  nue^.dato:=RL;
  nue^.sig:=L;
  L:=nue;
end;

procedure insertarEnElArbol(var a:arbol; rL:registroL ; legajo:integer);
begin
  if(a=nil)then begin
    new(a);
    a^.dato.legajo:=legajo;
    a^.dato.l:=nil;
    agregarAdelante(a^.dato.l,rL);
    a^.HI:=nil;
    a^.HD:=nil;
  end
  else begin
    if(a^.dato.legajo=legajo)then
      agregarAdelante(a^.dato.l,rL)
    else begin
      if(legajo < a^.dato.legajo)then
        insertarEnElArbol(a^.HI,rL,legajo)
      else
        insertarEnElArbol(a^.HD,rL,legajo);
    end;
      
  end;
  
end;

procedure cargarArbol(var a:arbol);
var 
  f:finales;
  rl:registroL;
begin
  leerFinal(f);
  while(f.legajo <> 0)do begin
    convertirALista(f,rl);
    insertarEnElArbol(a,rl,f.legajo);
    leerFinal(f);
  end;
end;



procedure cantidadAlumnosImpares(a:arbol;var cant:integer);
begin
  if(a<>nil)then begin
    if(a^.dato.legajo MOD 2 <> 0)then
      cant:=cant+1;
    cantidadAlumnosImpares(a^.HI,cant);
    cantidadAlumnosImpares(a^.HD,cant);
  end;
end;


function cantFinales(L:lista):integer;
var cant:integer;
begin
  cant:=0;
  while(L<>nil)do begin
    if(L^.dato.nota >= 4)then
      cant:=cant+1;
    L:=L^.sig;
  end;
  cantFinales:=cant;
end;


procedure finalesAprobados(a:arbol);
begin
  if(a<>nil)then begin
    writeln('legajo:', a^.dato.legajo, ' cant finales aprobados:', cantFinales(a^.dato.l));
    finalesAprobados(a^.HI);
    finalesAprobados(a^.HD);
  end;
end;


function promAlumno(l:lista):real;
var
  suma:integer;
  cant:integer;
begin
  suma:=0;
  cant:=0;
  while(l<>nil)do begin
    suma:=suma+l^.dato.nota;
    cant:=cant+1;
    l:=l^.sig;
  end;
  if(cant <> 0)then
    promAlumno:=suma/cant
  else
    promAlumno:=0;
end;


procedure agregarProm(var l:listaP ; rp:registroP);
var nue:listaP;
begin
  new(nue);
  nue^.dato:=rp;
  nue^.sig:=l;
  l:=l^.sig;
  
end;




procedure ListaPromedios(a:arbol; var l:listaP ; promedio:real);
var
  promAlum:real;
  r:registroP;
begin
  if(a<>nil)then begin
    promAlum:=promAlumno(a^.dato.l);
    if(promAlum > promedio)then begin
      r.legajo:=a^.dato.legajo;
      r.promedio:=promAlum;
      agregarProm(l,r);
    end;
    ListaPromedios(a^.HI,l,promedio);
    ListaPromedios(a^.HD,l,promedio);
  end;
end;


procedure imprimirLista(l:lista);
begin
  while(l<>nil)do begin
    writeln('materia:', l^.dato.codMat, ' fecha:', l^.dato.fecha, ' nota:', l^.dato.nota);
    l:=l^.sig;
  end;
end;

procedure imprimirNodo(r:registroA);
begin
  writeln('legajo:', r.legajo, ' lista:');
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
  
  
procedure imprimirListaPromedios(l:listaP);
begin
  while(l<>nil)do begin
    writeln('legajo:', l^.dato.legajo, ' promedio:', l^.dato.promedio:0:2);
    l:=l^.sig;
  end;
end;
  
var
  a:arbol;
  cant:integer;
  l:listaP;
  
Begin
  a:=nil;
  l:=nil;
  cant:=0;
  cargarArbol(a);
  imprimirArbol(a);
  writeln();
  cantidadAlumnosImpares(a,cant);
  writeln('cant de alumnos con legajo impar:', cant);
  writeln();
  finalesAprobados(a);
  writeln();
  ListaPromedios(a,l,6);
  writeln('alumnos con promedio mayor a:', 6, ' :');
  imprimirListaPromedios(l);
end.

  
  
  

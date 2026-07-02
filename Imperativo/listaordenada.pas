program ejer1;
type
   lista=^nodo;
   nodo = record
     dato:integer;
     sig:lista;
   end;



procedure ordenarLista(var l:lista ; num:integer);
  var nue,act,ant:lista;
  begin
    new(nue);
    nue^.dato:=num;
    act:=l;
    ant:=l;
    while(act <> nil)and(num > act^.dato)do begin
      ant:=act;
      act:=act^.sig;
    end;
    if(act=ant)then
      l:=nue
    else
      ant^.sig:=nue;
    nue^.sig:=act;
    
end;

procedure cargarListaOrdenada(var L:lista);
var num:integer;
begin
  num:=100+random(51);
  while(num <> 120)do begin
    ordenarLista(L,num);
    num:=100+random(51);
   end;
end;



procedure imprimirLista(L:lista);
begin
  while(L <> nil) do begin
    writeln(L^.dato);
    L:=L^.sig;
  end;
end;

function buscarElementoOrdenado(l:lista ; num:integer):boolean;
begin
  while(l<>nil)and(l^.dato < num)do begin
    l:=l^.sig;
  end;
  if(l<>nil)and(l^.dato=num)then
    buscarElementoOrdenado:= True 
  else
    buscarElementoOrdenado:= False ;
end;

var listaO:lista; numBuscado:integer;
Begin
  Randomize;
  listaO:=nil;
  cargarListaOrdenada(listaO);
  
  imprimirLista(listaO);
  
  writeln('ingrese elemento a buscar');
  readln(numBuscado);
  
  if(buscarElementoOrdenado(listaO,numBuscado))then
    writeln('elemento fue encontrado')
  else
    writeln('elemento no fue encontrado');
    
   
  
end.


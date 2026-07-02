program presentacion3;
type
  
  lista = ^nodo;
  nodo = record
      dato:integer;
      sig:lista;
  end;
 
 

  
procedure cargarLista(var L:lista;var ult:lista);
var ale:integer; aux:lista;
begin
  ale:=100 + random(51);
  while(ale <> 120) do begin
    new(aux);
    aux^.dato:=ale;
    aux^.sig:=nil;
    if(L = nil) then
       L:=aux
    else
    
       ult^.sig:=aux;
       
    ult:=aux;
    ale:=100 + random(51);
    
  end;
  
end;

procedure imprimirLista(L:lista);
begin
  while(L <> nil) do begin
    writeln(L^.dato);
    L:=L^.sig;
  end;
end;


function BuscarElemento(l:lista ; num:integer):boolean;
begin
  while(l<>nil)and(l^.dato<>num)do begin
    l:=l^.sig;
  end;
  if(l<>nil)and(l^.dato=num)then
    BuscarElemento:= True 
  else
    BuscarElemento:= False ;
end;
  

var listaN,ult:lista ; numABuscar:integer;
Begin
  ult:=nil;
  listaN:=nil;
  randomize;
  cargarLista(listaN,ult);
  
  imprimirLista(listaN);
  
  writeln('ingrese elemento');
  readln(numABuscar);
  
  if(BuscarElemento(listaN,numABuscar)) then
    writeln('elemento fue encontrado')
  else
    writeln('elemento no fue encontrado');
  
  
end.


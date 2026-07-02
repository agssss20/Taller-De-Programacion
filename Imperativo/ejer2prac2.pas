program listaRecursion;
const
  min=100;
  max=200;
type
  lista=^nodo;
  nodo=record
    dato:integer;
    sig:lista;
  end;

procedure agregarAdelante(var L:lista ; num:integer);
var nue:lista;
begin
  new(nue);
  nue^.dato:=num;
  nue^.sig:=L;
  L:=nue;
end;

procedure CargarLista (var Li:lista);

  procedure cargarListaRecursiva (var L:lista);
  var valor: integer;
  begin
    valor:= min + random (max - min + 1);
    if (valor <> 100 ) 
    then begin
          agregarAdelante(L,valor);
          cargarListaRecursiva (L);
         end;
  end;
  
begin
  cargarListaRecursiva (Li);
end;


procedure imprimirListaEnOrden(L:lista);
begin
  if(L <> nil)then begin
    imprimirListaEnOrden(L^.sig);
    writeln(L^.dato, '');
  end;
end;

procedure imprimirListaInversa(L:lista);
begin
  if(L <> nil)then begin
    writeln(L^.dato, '');
    imprimirListaInversa(L^.sig);
  end;
end;

function  encontrarMinimo (L:lista): integer;
 
  function minimoRecursivo(L:lista ; minim:integer):integer;
  begin
    if(L <> nil)then begin
      if(minim > L^.dato)then
        minim:=L^.dato;
      minimoRecursivo:=minimoRecursivo(L^.sig,minim);
    end
    else 
      minimoRecursivo:=minim;
  end;
  
var minim:integer;
begin
  minim:=9999;
  encontrarMinimo:=minimoRecursivo(L,minim);
end;     


function encontrarValor (L:lista; valor: integer): boolean;
  
  function encontrarValorRecursivo(L:lista ; valor:integer; encontrado:boolean):boolean;
  begin
    if(L <> nil)then begin
      if(valor = L^.dato)then
        encontrado:=True;
      encontrarValorRecursivo:=encontrarValorRecursivo(L^.sig,valor,encontrado);
    end
    else
      encontrarValorRecursivo:=encontrado;
  end;
  
var encontrado:boolean;
begin
  encontrado:=False;
  encontrarValor:=encontrarValorRecursivo(L,valor,encontrado);
end; 

var
  lis:lista;
  minimo,valor:integer;
  encontre:boolean;
begin
  randomize;
  lis:=nil;
  CargarLista(lis);
  writeln('en orden normal: ');
  imprimirListaEnOrden(lis);
  writeln;
  writeln('en orden inverso: ');
  imprimirListaInversa(lis);
  writeln;
  writeln('minimo valor de la lista: ');
  minimo:=encontrarMinimo(lis);
  writeln('el minimo es : ',minimo);
  writeln;
  writeln;
  writeln('ingrese valor a buscar: ');
  readln(valor);
  encontre:=encontrarValor(lis,valor);
  writeln;
  writeln;
  if (encontre) then writeln('El ', valor, ' esta en la lista')
                else writeln('El ', valor, ' no esta en la lista');
end.

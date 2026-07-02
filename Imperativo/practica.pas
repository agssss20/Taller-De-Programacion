procedure seleccion(var v:vector);
var
  i,j,pos:integer;
  item:regVector;
begin
  for i:= 1 to dimF-1 do begin
    pos:=i;
    for j:=i+1 to dimF do begin
      if(v[j].cant > v[pos].cant)then{de mayor a menor}
        pos:=j;
    end;
    item:=v[pos];
    v[pos]:=v[i];
    v[i]:=item;
  end;
end;
   
   
   
   
   
   
   
   


procedure seleccion(var v:vectorOficina ; dimL:rango);
var i, j, pos: rango; item: oficina;	
		
begin
 for i:= 1 to dimL - 1 do 
 begin {busca el mínimo y guarda en pos la posición}
   pos := i;
   for j := i+1 to dimL do 
        if (v[j].codI < v[pos].codI) then pos:=j;

   {intercambia v[i] y v[pos]}
   item := v[pos];   
   v[pos] := v[i];   
   v[i] := item;
 end;
end;



procedure busquedaDicotomica(v:vector ; ini,fin:rango ; var pos:integer ; n:integer);
var 
  medio:integer;
begin
  medio:=(ini+fin) div 2;
  if(ini <= fin)then begin
    if(v[medio] = n)then
       pos:=medio
    else begin
      if(v[medio] > n)then
        busquedaDicotomica(v,ini,medio-1,pos,n)
      else
        busquedaDicotomica(v,medio+1,fin,pos,n);
    end;
  end;
  else
    pos:=-1;
end;



















procedure busquedaDicotomica(v:vector; ini,fin:rango ; dato:integer ; var pos:integer);
var medio:integer;
begin
  medio:=(ini+fin)div 2;
  writeln(' ini ' , ini , ' fin ' , fin , ' N ' , dato , ' pos ' , pos , ' medio ' , medio);
  if(ini<=fin)then begin
    if(v[medio]=dato)then
      pos:=medio
    else 
      if(v[medio] > dato) then
        busquedaDicotomica(v,ini,medio-1,dato,pos)
      else
        busquedaDicotomica(v,medio+1,fin,dato,pos);
  end  
  else
    pos:=-1;
    
end;

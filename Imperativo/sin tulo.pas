program ej;
type
  rango = 1..12;
var
  numeroMes:rango;
begin
  randomize;
  numeroMes:=random(12)+1;
end.

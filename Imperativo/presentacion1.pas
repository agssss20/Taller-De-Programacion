program ProgramaNumAleatorio;

var ale,a,b,f: integer;


begin
     writeln('ingrese un extremo');
     readln(a);
     writeln('ingrese un otro extremo');
     readln(b);
     writeln('ingrese un numero');
     readln(f);
     ale:=0;
     while(ale <>f)do begin
        randomize; 
     
        ale := random (b - a + 1) + a; 

        writeln ('El numero aleatorio generado es: ', ale);

	    
        readln;
   
      end;
end.

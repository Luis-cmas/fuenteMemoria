%propabilidad y entropia de una fuente con memoria de 1 simbolo
% 
% Repetir la parte 2 de la práctica, pero ahora será necesario considerar que la fuente de 
% texto tiene memoria de 1 símbolo, por lo que será necesario estimar la matriz de probabilidades
% de transición, las probabilidades de los estados, las entropías condicionales y la entropía total.
% Como ejercicio complementario, usen el modelo que obtuvieron para simular esa misma fuente
% (con memoria 1) y generar un texto de ejemplo de al menos unos 250 caracteres.
% La fuente de memoria 2 se deja como un "plus".
close all;
clear all;


archivo=fopen('prueba.txt','r');
texto = fscanf(archivo,'%c'); %guardo archivo en un vector
numcaracteres=length(texto);  %numero de caracteres del archivo
fclose(archivo);

%volvemos minusculas y quitamos acentos
textomin=lower(texto);
texto1=replace(textomin,'á','a');
texto2=replace(texto1,'é','e');
texto3=replace(texto2,'í','i');
texto4=replace(texto3,'ó','o');
textof=replace(texto4,'ú','u');

abecedario =['a','b','c','d','e','f','g','h','i','j','k','l','m','n','ñ','o','p','q','r','s','t','u','v','w','x','y','z',' ','?',',','.','!','¿','¡'];
contador = zeros(1,length(abecedario));

%disp(textof);
%contamos el numero de letras 
for i=1:numcaracteres
    for j=1:length(abecedario)
        if(textof(i) == abecedario(j))
            contador(j)= contador(j)+1;
        end
    end
end    
bar(abecedario,contador);
disp(contador);





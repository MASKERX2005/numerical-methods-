%Etant donné un intervalle [a,b] et une fonction continue f, le
%programme approche l'intégral de f entre a et b
%Paramètre :
%a,b :l'intervalle [a,b]
%n : l'intervalle [a,b] est partionné en n intervalles
%f : la fonction à intégrer
%
f=inline('1./(1.+x)');
a=input('donner a :');
b=input('donner b :');
n =100;
%--------- Calcul de la valeur approché de l'intégral de f ---
h=(b-a)/n; ST=h*(f(a)+f(b))/2;
for i=1:n-1
xi=a+i*h;
%  COMPLETER La formule de trapèze  
ST= ST + h*f(xi) ; 
end
fprintf('%1.20f \n',ST)
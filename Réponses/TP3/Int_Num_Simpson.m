%Etant donné un intervalle [a,b] et une fonction continue f, le
%programme approche l'intégral de f entre a et b
%Paramètre :
%a,b :l'intervalle [a,b]
%n : l'intervalle [a,b] est partionné en n intervalles (n est pair)
%f : la fonction à intégrer
%
f=inline('1./(1.+x)');
a=input('donner a :');
b=input('donner b:');
% ------------------ n est pair --------------------
n=100; p=n/2;
%--------- Calcul de la valeur approché de l'intégral de f ---
h=(b-a)/(2*p); S1=0; S2=0;
%--------------- Formule de simpson A COMPLETER -----------
for i=1:p
    % COMPLETER les termes impairs
xi1=a+ (2*i-1)*h ; 
S1 = S1+f(xi1);
end 
    % COMPLETER les termes pairs
for i=1:p-1
xi2=a+ 2*i*h ; 
S2=S2+f(xi2);
end
% COMPLETER la formule finale
SS=h/3*(f(a)+f(b)+4*S1+2*S2); 
fprintf('SS=%1.20f\n',SS)
%Etant donné une fonction f et df sa dérivée
%NMAX: le nombre maximal d'itérations
%x0: la valeur initiale
%eps: la précision
f=inline('cos(x)-x^3');
df=inline('-sin(x)-3*x^2');
NMAX=200;
x0=0.05;
k=1;
eps=10^(-10);
err=eps+1;
xn=x0;
fprintf('x%d =%21.2f \n',k-1,x0)
while((err>eps)&(k<=NMAX))
    %Completer la fonction 
xnplus1 =xn - f(xn)/df(xn);
x= xnplus1;
fprintf('x%d =x%d-f(x%d)/df(x%d)= %2.20f f(x%d)=%2.20f \n',k,k-1,k-1,k-1,x,k,f(x))
err=abs(x-x0);
xn=x;
k=k+1;
end
fprintf('La racine de f est x=%2.12f\n',x)
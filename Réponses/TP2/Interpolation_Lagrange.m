%Etant donne une fonction continue f
%Le programme interpole la fonction f par un polynôme
%p aux points xData(j).
%xData(j) : est le j-eme point d'interpolation.
%yData(j) : la valeur de la fonction f au point xData(j).
xData = [-1;-0.5;0;0.5;1]; yData = [-1.5;0;0.25;0;0];
n =length(xData);
k=1;
for x = -1.2: 0.001: 1.2
pol=0;
for j= 1: n
%----------- calcul de phi_j( la le j eme fonction de base) au point x ------
phi_j=1;
for i = 1 : n
if(i~=j)
    % COMPLETER la formule de lagrange 
phi_j=phi_j*(x - xData(i)) / (xData(j) - xData(i));
end
end
%-- évalue pol au point x --
pol=pol+phi_j*yData(j);
end
X(k)=x;
P(k)=pol; %P(x)
k=k+1;
fprintf('X(%d)=%2.3f P(%2.3f)=%2.10f \n',k,x,x,pol)
end
%----------Construction du graphe du polynôme d'interpolation-----------
plot(xData,yData,'*',X,P,'-')
h =legend('points d''interpolation','l''interpolant de f',1);
hold on
yyy=-3:0.01:2;
xx=-1.5:0.001:1.5;
plot(xx,0,'r--',0,yyy,'r--')
hold on
#Askhsh 1.1

function s=MCpi(n)

  #sq side
  a=10000000;
  
  #Random points
  x=randi([0,a], 1, n);
  y=randi([0,a], 1, n);
  
  #counter
  points=0;
  
  #circle Cordinates
  r=a/2;
  
  #inside points
  inside=((x-r).^2+(y-r).^2)<=r^2;
  points=sum(inside);
  
   #graph of Circle
  theta=linspace(0, 2*pi, 100);
  xCircle=r+r*cos(theta);
  yCircle=r+r*sin(theta);
  
  #circle Plot
  figure;
  plot(x,y,"or");
  title("Monte Carlo for PI");
  hold on
  plot(xCircle, yCircle);
  hold off

  printf("Inside points :  %i\n", points);
  printf("Total points : %i\n", n);
  
  #final result
  s=4*(points/n);
  printf("Result: %i\n\n", s);
  
endfunction
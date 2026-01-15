function lab2(N)
  
  %lab2.1
  combinations = dec2bin(0:(2^3)-1) - '0'

    #default all ok
    s = 1;

    for i=1:8
      outputGate = circuit( combinations(i,1) , combinations(i,2) , combinations(i,3))
      if (!(checkIfCorrect( combinations(i,1) , combinations(i,2) , combinations(i,3), outputGate)))
        #not fit then wrong
        printf("NOT FOUND!\n")
        s = 0;
        break;
      endif
    endfor

    #print if all ok
    printf("CHECK MODEL IF CORRECT: %i\n",s);
    
   %%lab2.2
  [d,e,f] = circuit(0.5,0.5,0.5);
  esw_e = 2*e*(1-e);
  esw_f = 2*f*(1-f);
  esw_d = 2*d*(1-d);
  printf("ESW_E: %f \n", esw_e);
  printf("ESW_F: %f \n", esw_f);
  printf("ESW_D: %f \n", esw_d);
  
  %%lab2.3
  Workload = [0 0 0; 1 1 1];

  for i=1:N
    Workload = [Workload; round(mod(rand(),2)), round(mod(rand(),2)) , round(mod(rand(),2)) ];
  endfor

  #counting the rows
  vectorsNumber=size(Workload, 1);

  #counting the columns
  gateInputsNumber=size(Workload, 2);

  #initialize the default output as zero
  gateOutput=0;

  #countinng switches
  switchesNumber=0;
  for i = 1:vectorsNumber
    NewGateOutput = circuit( Workload(i,1) , Workload(i,2) , Workload(i,3) );
    if (gateOutput==NewGateOutput)
        continue;
    else
        gateOutput=NewGateOutput;
            switchesNumber=switchesNumber+1;
    end
    

  endfor
  printf ("end\n");
  switchesNumber
  vectorsNumber
  SwitchingActivity=switchesNumber/vectorsNumber
endfunction

#our model
function [d,e,f] = circuit(a,b,c)

  e = sp2AND(a,b);
  f = spNOT(c);
  d = sp2AND(e,f);
endfunction

#to validate our model
function stat = checkIfCorrect(a,b,c,d)

  %%  A  B  C | O
  %%  0  0  0 | 0
  %%  0  0  1 | 0
  %%  0  1  0 | 0
  %%  0  1  1 | 0
  %%  1  0  0 | 0
  %%  1  0  1 | 0
  %%  1  1  0 | 1
  %%  1  1  1 | 0

  if (  ((a==0) && (b==0) && (c==0) && (d==0))
        ||
        ((a==0) && (b==0) && (c==1) && (d==0))
        ||
        ((a==0) && (b==1) && (c==0) && (d==0))
        ||
        ((a==0) && (b==1) && (c==1) && (d==0))
        ||
        ((a==1) && (b==0) && (c==0) && (d==0))
        ||
        ((a==1) && (b==0) && (c==1) && (d==0))
        ||
        ((a==1) && (b==1) && (c==0) && (d==1))
        ||
        ((a==1) && (b==1) && (c==1) && (d==0))
    )
    stat = 1;
   else
    stat = 0;
  endif
endfunction

#SignalProbabilities functions
function s=sp2AND(input1sp, input2sp)
  %printf("AND Gate for input probabilities (%f %f):\n",input1sp,input2sp);
  s = input1sp*input2sp;
endfunction

function s=spNOT(input1sp)
  %printf("AND Gate for input probabilities (%f):\n",input1sp);
  s = (1-input1sp);
endfunction
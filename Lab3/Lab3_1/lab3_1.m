%Lab3.1

function lab3_1()
  circuit_tb()
  calculate_esw()
  calculate_esw_4977()
  calculate_esw_5123()
endfunction

function [d,e,f]= circuit(a,b,c)
  SignalTable=[a,b,c,0,0,0];
  
  %AND gate
  E1.type='AND';
  E1.inputs=[1,2];
  E1.output=5;
  
  %NOT gate
  E2.type='NOT';
  E2.inputs=[3];
  E2.output=6;
  
  %AND gate
  E3.type='AND';
  E3.inputs=[5,6];
  E3.output=4;
  
  ElementsTable=[E1,E2,E3];
  
  %Outputs
  SignalTable=process(E1, SignalTable);
  SignalTable = process(E2,SignalTable);
  SignalTable = process(E3,SignalTable);
  
  d=SignalTable(4);
  e=SignalTable(5);
  f=SignalTable(6);
endfunction

function signalTable=process(element, SignalTable)
  if (element.type == 'AND')
    SignalTable(element.output) = sp2AND(SignalTable(element.inputs(1)) , SignalTable(element.inputs(2)));
  elseif(element.type == 'NOT')
    SignalTable(element.output) = spNOT(SignalTable(element.inputs(1)));
  endif
  
  signalTable=SignalTable;
endfunction

function circuit_tb()
  combinations = dec2bin(0:(2^3)-1) - '0';
  combinations

  for i=1:8
    a = combinations(i,1);
    b = combinations(i,2);
    c = combinations(i,3);

    d = circuit(a,b,c);
    d

    if(!checkIfCorrect(a,b,c,d))
      printf("UNEXPECTED OUTPUT \n");
      break;
    endif
  endfor

  printf("EVERYTHING WORKS PERFECT!\n");
endfunction

function calculate_esw()
   [d,e,f] = circuit(0.5,0.5,0.5);

  esw_d = 2*d*(1-d);
  esw_e = 2*e*(1-e);
  esw_f = 2*f*(1-f);

  printf("----a=b=c=0.5----\n")
  #print the switching activity
  printf("ESW_D: %f\n", esw_d);
  printf("ESW_E: %f\n", esw_e);
  printf("ESW_F: %f\n", esw_f);
endfunction

function calculate_esw_4977()
   [d,e,f] = circuit(0.4977,0.4977,0.4977);

  esw_d = 2*d*(1-d);
  esw_e = 2*e*(1-e);
  esw_f = 2*f*(1-f);

  printf("----a=b=c=0.4977----\n")
  #print the switching activity
  printf("ESW_D: %f\n", esw_d);
  printf("ESW_E: %f\n", esw_e);
  printf("ESW_F: %f\n", esw_f);
endfunction

function calculate_esw_5123()
   [d,e,f] = circuit(0.5123,0.5123,0.5123);

  esw_d = 2*d*(1-d);
  esw_e = 2*e*(1-e);
  esw_f = 2*f*(1-f);

  printf("----a=b=c=0.5123----\n")
  #print the switching activity
  printf("ESW_D: %f\n", esw_d);
  printf("ESW_E: %f\n", esw_e);
  printf("ESW_F: %f\n", esw_f);
endfunction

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

function s=sp2AND(input1sp, input2sp)
  s = input1sp*input2sp;
endfunction

function s=spNOT(input1sp)
  s = (1-input1sp);
endfunction
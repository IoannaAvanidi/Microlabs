%%%
%%%
%%% τρέχετε το πρόγραμμα ως:
%%% signalprobs(input1sp,input2sp)
%%%
%%% Παραδείγματα:
%%% >> signalprobs(0.5,0.5)
%%% AND Gate for input probabilities (0.500000 0.500000):
%%% ans =  0.25000
%%% OR Gate for input probabilities (0.500000 0.500000):
%%% ans =  0.75000
%%% XOR Gate for input probabilities (0.500000 0.500000):
%%% NAND Gate for input probabilities (0.500000 0.500000):
%%% NOR Gate for input probabilities (0.500000 0.500000):
%%%
%%%
%%% >> signalprobs(0,0)
%%% AND Gate for input probabilities (0.00000 0.00000):
%%% ans =  0
%%% OR Gate for input probabilities (0.00000 0.00000):
%%% ans =  0
%%% XOR Gate for input probabilities (0.00000 0.00000):
%%% NAND Gate for input probabilities (0.00000 0.00000):
%%% NOR Gate for input probabilities (0.00000 0.00000):
%%%
%%% >> signalprobs(1,1)
%%% AND Gate for input probabilities (1.00000 1.00000):
%%% ans =  1
%%% OR Gate for input probabilities (1.00000 1.00000):
%%% ans =  1
%%% XOR Gate for input probabilities (1.00000 1.00000):
%%% NAND Gate for input probabilities (1.00000 1.00000):
%%% NOR Gate for input probabilities (1.00000 1.00000):
%%%
%%%
%%%
%%% Οι συναρτήσεις που υπολογίζουν τα signal probabilities
%%% AND και OR πυλών δύο εισόδων έχουν ήδη υλοποιηθεί παρακάτω.
%%% Οι συναρτήσεις που υπολογίζουν τα signal probabilities
%%% XOR, NAND και NOR πυλών δύο εισόδων είναι ημιτελής.
%%% (α) Σας ζητείτε να συμπληρώσετε τις υπόλοιπες ημιτελής συναρτήσεις για τον υπολογισμό
%%% των signal probabilities XOR,NAND και NOR 2 εισόδων πυλών.
%%% (β) γράψτε συναρτήσεις για τον υπολογισμό των signal probabilities
%%% AND, OR, XOR, NAND, NOR πυλών 3 εισόδων
%%% (γ) γράψτε συναρτήσεις για τον υπολογισμό των signal probabilities
%%% AND, OR, XOR, NAND, NOR πυλών Ν εισόδων


function s=signalprobs(varargin)
   Pout_sp2AND=sp2AND(varargin{1}, varargin{2})
   Pout_sp2OR =sp2OR(varargin{1}, varargin{2})

  % Οι παρακάτω συναρτήσεις πρέπει να ολοκληρωθούν για το (α)
   Pout_sp2XOR = sp2XOR(varargin{1}, varargin{2});
  Pout_sp2NAND = sp2NAND(varargin{1}, varargin{2});
  Pout_sp2NOR = sp2NOR(varargin{1}, varargin{2});

  % Οι παρακάτω συναρτήσεις πρέπει να γραφούν εξ'ολοκλήρου για το (β)
  Pout_sp3AND = sp3AND(varargin{1},  varargin{2}, varargin{3})
  Pout_sp3OR = sp3OR(varargin{1},  varargin{2}, varargin{3})
  Pout_sp3XOR = sp3XOR(varargin{1},  varargin{2}, varargin{3});
  Pout_sp3NAND = sp3NAND(varargin{1},  varargin{2}, varargin{3});
  Pout_sp3NOR =  sp3NOR(varargin{1},  varargin{2}, varargin{3});

  % Οι παρακάτω συναρτήσεις πρέπει να γραφούν εξ'ολοκλήρου για το (γ)
  %% προσοχή: πρέπει να παίζουν ανεξάρτητα του πόσες εισόδους τους δίνετε
  Pout_spAND = spAND(varargin{:})
  Pout_spOR = spOR(varargin{:})
  Pout_spXOR =  spXOR(varargin{:});
  Pout_spNAND = spNAND(varargin{:});
  Pout_spNOR = spNOR(varargin{:});

  %%%%Δ ΕΡΩΤΗΜΑ
  %This is for Switching Activity Computation - Esw=2*Pout*(1-Pout)

  printf("\nSwitching Activity Computation\n\n");

  % 2-input
  switchinActivityPout_sp2AND = 2*Pout_sp2AND*(1-Pout_sp2AND);
  printf("ESW_sp2AND: %f\n\n", switchinActivityPout_sp2AND);
  switchinActivityPout_sp2OR = 2*Pout_sp2OR*(1-Pout_sp2OR);
  printf("ESW_sp2OR: %f\n\n", switchinActivityPout_sp2OR);
  switchinActivityPout_sp2XOR = 2*Pout_sp2XOR*(1-Pout_sp2XOR);
  printf("ESW_sp2XOR: %f\n\n", switchinActivityPout_sp2XOR);
  switchinActivityPout_sp2NOR = 2*Pout_sp2NOR*(1-Pout_sp2NOR);
  printf("ESW_sp2NOR: %f\n\n", switchinActivityPout_sp2NOR);

  % 3-way
  switchinActivityPout_sp3AND = 2*Pout_sp3AND*(1-Pout_sp3AND);
  printf("ESW_sp3AND: %f\n\n", switchinActivityPout_sp3AND);
  switchinActivityPout_sp3OR = 2*Pout_sp3OR*(1-Pout_sp3OR);
  printf("ESW_sp3OR: %f\n\n", switchinActivityPout_sp3OR);
  switchinActivityPout_sp3XOR = 2*Pout_sp3XOR*(1-Pout_sp3XOR);
  printf("ESW_sp3XOR: %f\n\n", switchinActivityPout_sp3XOR);
  switchinActivityPout_sp3NAND = 2*Pout_sp3NAND*(1-Pout_sp3NAND);
  printf("ESW_sp3NAND: %f\n\n", switchinActivityPout_sp3NAND);
  switchinActivityPout_sp3NOR = 2*Pout_sp3NOR*(1-Pout_sp3NOR);
  printf("ESW_sp3NOR: %f\n\n", switchinActivityPout_sp3NOR);


  %n-way
  switchinActivityPout_spAND = 2*Pout_spAND*(1-Pout_spAND);
  printf("ESW_spAND: %f\n\n", switchinActivityPout_spAND);
  switchinActivityPout_spOR = 2*Pout_spOR*(1-Pout_spOR);
  printf("ESW_spOR: %f\n\n", switchinActivityPout_spOR);
  switchinActivityPout_spXOR = 2*Pout_spXOR*(1-Pout_spXOR);
  printf("ESW_spXOR: %f\n\n", switchinActivityPout_spXOR);
  switchinActivityPout_spNAND = 2*Pout_spNAND*(1-Pout_spNAND);
  printf("ESW_spNAND: %f\n\n", switchinActivityPout_spNAND);
  switchinActivityPout_spNOR = 2*Pout_spNOR*(1-Pout_spNOR);
  printf("ESW_spNOR: %f\n\n", switchinActivityPout_spNOR);

  s=0; %in case....

endfunction
%

%%%%Α ΕΡΩΤΗΜΑ
% 2-input AND gate truth table
% 0 0:0
% 0 1:0
% 1 0:0
% 1 1:1
%% signal probability calculator for a 2-input AND gate
%% input1sp: signal probability of first input signal
%% input2sp: signal probability of second input signal
%%        s: output signal probability
function s=sp2AND(input1sp, input2sp)
  printf("AND Gate for input probabilities (%f %f):\n",input1sp,input2sp)
  s = input1sp*input2sp;
 endfunction

% 2-input OR gate truth table
% 0 0:0
% 0 1:1
% 1 0:1
% 1 1:1
%% signal probability calculator for a 2-input OR gate
%% input1sp: signal probability of first input signal
%% input2sp: signal probability of second input signal
%%        s: output signal probability
function s=sp2OR(input1sp, input2sp)
  printf("OR Gate for input probabilities (%f %f):\n",input1sp,input2sp)
  s = 1-(1-input1sp)*(1-input2sp);
endfunction


% 2-input XOR gate truth table
% 0 0:0
% 0 1:1
% 1 0:1
% 1 1:0
%% signal probability calculator for a 2-input XOR gate
%% input1sp: signal probability of first input signal
%% input2sp: signal probability of second input signal
%%        s: output signal probability
function s=sp2XOR(input1sp, input2sp)
  printf("XOR Gate for input probabilities (%f %f):\n",input1sp,input2sp)
  s =((1-input1sp)*input2sp)+((1-input2sp)*input1sp)
endfunction


% 2-input NAND gate truth table
% 0 0:1
% 0 1:1
% 1 0:1
% 1 1:0
%% signal probability calculator for a 2-input XOR gate
%% input1sp: signal probability of first input signal
%% input2sp: signal probability of second input signal
%%        s: output signal probability
function s=sp2NAND(input1sp, input2sp)
  printf("NAND Gate for input probabilities (%f %f):\n",input1sp,input2sp)
  s = (((1-input1sp)*(1-input2sp)))+((1-input1sp)*input2sp)+(input1sp*(1-input2sp))
endfunction



% 2-input NOR gate truth table
% 0 0:1
% 0 1:0
% 1 0:0
% 1 1:0
%% signal probability calculator for a 2-input NOR gate
%% input1sp: signal probability of first input signal
%% input2sp: signal probability of second input signal
%%        s: output signal probability
function s=sp2NOR(input1sp, input2sp)
  printf("NOR Gate for input probabilities (%f %f):\n",input1sp,input2sp)
  s =  (1-input1sp)*(1-input2sp)
endfunction

%%%%Β ΕΡΩΤΗΜΑ
function s=sp3AND(input1sp, input2sp, input3sp)
   printf("AND Gate for input probabilities (%f %f) %f:\n",input1sp,input2sp, input3sp)
   s=input1sp*input2sp*input3sp
endfunction

function s=sp3OR(input1sp, input2sp, input3sp)
  printf("OR Gate for input probabilities (%f %f) %f:\n",input1sp,input2sp, input3sp)
   s = (((1-input1sp)*(1-input2sp)*input3sp)) + ((1-input1sp)*input2sp*(1-input3sp)) + ((1-input1sp)*input2sp*input3sp) + (input1sp*(1-input2sp)*(1-input3sp)) + (input1sp*(1-input2sp)*input3sp) + (input1sp*input2sp*(1-input3sp)) + (input1sp*input2sp*input3sp) ;
endfunction

function s=sp3XOR(input1sp, input2sp, input3sp)
   printf("XOR Gate for input probabilities (%f %f %f):\n",input1sp,input2sp, input3sp);
  s = ((1-input1sp)*(1-input2sp)*input3sp) + ((1-input1sp)*input2sp*(1-input3sp)) + (input1sp*(1-input2sp)*(1-input3sp)) + (input1sp*input2sp*input3sp);
endfunction

function s=sp3NAND(input1sp, input2sp, input3sp)
   printf("NAND Gate for input probabilities (%f %f %f):\n",input1sp,input2sp, input3sp);
  s = ((1-input1sp)*(1-input2sp)*(1-input3sp)) + ((1-input1sp)*(1-input2sp)*input3sp) + ((1-input1sp)*input2sp*(1-input3sp)) + ((1-input1sp)*input2sp*input3sp) + (input1sp*(1-input2sp)*(1-input3sp)) + (input1sp*(1-input2sp)*input3sp) + (input1sp*input2sp*(1-input3sp));
endfunction

function s=sp3NOR(input1sp, input2sp, input3sp)
  printf("NOR Gate for input probabilities (%f %f %f):\n",input1sp,input2sp, input3sp);
  s =((1-input1sp)*(1-input2sp)*(1-input3sp));
endfunction

%%%%%%Γ ΕΡΩΤΗΜΑ
function s=spAND(varargin)
  probability=1.0;
  printf("AND N Gates for input probabilities");
  for i=1:nargin
    printf("(%f)", varargin{i});
    probability*=varargin{i};
  endfor

  printf("(%f)\n");
  s=probability
endfunction

function s=spOR(varargin)
  n = nargin;

  #print message
  printf("OR  N Gates for input probabilities");
  for i=1:n
    printf(" (%f )",varargin{i});
  endfor
  printf("\n");

  #this is total probability
  totalProbability = 0.0;

  combinations = dec2bin(0:((2^n)-1)) - '0'; #to - '0' to bazoume gia tis sigriseis meta

  #2^n-1 argotera
  nRows = size(combinations,1);

  for i=1:nRows

    outputGate = combinations(i,1);
    currentProb = 1.0;

    if( combinations(i,1) == 0)
      currentProb *= (1-varargin{1});
    else
      currentProb *= (varargin{1});
    endif
    #take the row
    for j=2:n
      outputGate = or(outputGate,combinations(i,j));
      if( combinations(i,j) == 0 )
        currentProb *= (1-varargin{j});
      else
        currentProb *= (varargin{j});
      endif
    endfor

    if (outputGate == 1)
      totalProbability+=currentProb;
    endif
  endfor

  s = totalProbability;
endfunction

function s=spXOR(varargin)
   n = nargin;

  #print message
  printf("XOR  N Gates for input probabilities");
  for i=1:n
    printf(" (%f )",varargin{i});
  endfor
  printf("\n");

  #this is total probability
  totalProbability = 0.0;

  combinations = dec2bin(0:((2^n)-1)) - '0'; #to - '0' to bazoume gia tis sigriseis meta
  nRows = size(combinations,1);

  for i=1:nRows

    outputGate = combinations(i,1);
    currentProb = 1.0;

    if( combinations(i,1) == 0)
      currentProb *= (1-varargin{1});
    else
      currentProb *= (varargin{1});
    endif

    #take the row
    for j=2:n
      outputGate = xor(outputGate,combinations(i,j));
      if( combinations(i,j) == 0 )
      currentProb *= (1-varargin{j});
      else
        currentProb *= (varargin{j});
      endif
    endfor

    if (outputGate == 1)
      totalProbability+=currentProb;
    endif
  endfor

  s = totalProbability;

endfunction

function s=spNAND(varargin)
   n = nargin;

  #print message
  printf("NAND  N Gates for input probabilities");
  for i=1:n
    printf(" (%f )",varargin{i});
  endfor
  printf("\n");

  #this is total probability
  totalProbability = 0.0;

  combinations = dec2bin(0:((2^n)-1)) - '0'; #to - '0' to bazoume gia tis sigriseis meta
  nRows = size(combinations,1);

  for i=1:nRows

    outputGate = combinations(i,1);
    currentProb = 1.0;

    if( combinations(i,1) == 0)
      currentProb *= (1-varargin{1});
    else
      currentProb *= (varargin{1});
    endif

    #take the row
    for j=2:n
      outputGate = !(and(outputGate,combinations(i,j)));
      if( combinations(i,j) == 0 )
      currentProb *= (1-varargin{j});
      else
        currentProb *= (varargin{j});
      endif
    endfor

    if (outputGate == 1)
      totalProbability+=currentProb;
    endif
  endfor

  s = totalProbability;

endfunction

function s=spNOR(varargin)
   n = nargin;
  probability = 1.0;

  #print message
  printf("NOR  N Gates for input probabilities");
  for i=1:n
    printf(" (%f )",varargin{i});
    probability*=(1-varargin{i});
  endfor
  printf("\n");


  s = probability;
endfunction

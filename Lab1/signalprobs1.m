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
  printf("=============\n")
  printf("2-Input Gates\n")
  sp2AND(varargin{1}, varargin{2})
  sp2OR(varargin{1}, varargin{2})

  % Οι παρακάτω συναρτήσεις πρέπει να ολοκληρωθούν για το (α)
  %printf("XOR Gate for input probabilities (%f %f):\n",varargin{1},varargin{2})
  sp2XOR(varargin{1}, varargin{2})
  sp2NAND(varargin{1}, varargin{2})
  sp2NOR(varargin{1}, varargin{2})

  % Οι παρακάτω συναρτήσεις πρέπει να γραφούν εξ'ολοκλήρου για το (β)
  if (length(varargin) > 2)
    printf("=============\n")
    printf("3-Input Gates\n")
    sp3AND(varargin{1}, varargin{2}, varargin{3})
    sp3OR(varargin{1}, varargin{2}, varargin{3})
    sp3XOR(varargin{1}, varargin{2}, varargin{3})
    sp3NAND(varargin{1}, varargin{2}, varargin{3})
    sp3NOR(varargin{1}, varargin{2}, varargin{3})
  endif

  % Οι παρακάτω συναρτήσεις πρέπει να γραφούν εξ'ολοκλήρου για το (γ)
  %% προσοχή: πρέπει να παίζουν ανεξάρτητα του πόσες εισόδους τους δίνετε
  printf("=============\n")
  printf("%d-Input Gates\n", length(varargin))
  outputspAND = spAND(varargin)
  outputspOR = spOR(varargin)
  outputspXOR = spXOR(varargin)
  outputspNAND = spNAND(varargin)
  outputspNOR = spNOR(varargin)

  % (δ) κλήση συναρτήσεων για υπολογισμό switching activity Esw
  printf("=============\n")
  printf("Switching Activity for the %d-Input Gates\n", length(varargin))
  computeEsw(outputspAND, "AND")
  computeEsw(outputspOR, "OR")
  computeEsw(outputspXOR, "XOR")
  computeEsw(outputspNAND, "NAND")
  computeEsw(outputspNOR, "NOR")

end
%

% 2-input AND gate truth table
% 0 0:0
% 0 1:0
% 1 0:0
% 1 1:1
%% signal probability calculator for a 2-input AND gate
%% input1sp: signal probability of first input signal
%% input2sp: signal probability of second input signal
%%        s: output signal probability
function s = sp2AND(input1sp, input2sp)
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
function s = sp2OR(input1sp, input2sp)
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
function s = sp2XOR(input1sp, input2sp)
  printf("XOR Gate for input probabilities (%f %f):\n",input1sp,input2sp)
  s = (1-input1sp)*(input2sp) + (input1sp)*(1-input2sp);
endfunction


% 2-input NAND gate truth table
% 0 0:1
% 0 1:1
% 1 0:1
% 1 1:0
%% signal probability calculator for a 2-input NAND gate
%% input1sp: signal probability of first input signal
%% input2sp: signal probability of second input signal
%%        s: output signal probability
function s = sp2NAND(input1sp, input2sp)
  printf("NAND Gate for input probabilities (%f %f):\n",input1sp,input2sp)
  s = 1 - input1sp*input2sp;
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
function s = sp2NOR(input1sp, input2sp)
  printf("NOR Gate for input probabilities (%f %f):\n",input1sp,input2sp)
  s = (1-input1sp)*(1-input2sp);
endfunction

% 3-input OR gate truth table
% I1 I2 I3 | O
%  0  0  0 | 0
%  X  X  1 | 1
%  X  1  X | 1
%  1  X  X | 1
%%signal probability function for a 3-input OR gate
%%input1-3sp: signal probabilities of first, second and third signal respectively
%%         s: output signal probability
function s = sp3OR(input1sp, input2sp, input3sp)
  printf("OR Gate for input probabilities (%f %f %f):\n", input1sp, input2sp, input3sp)
  s = 1 - (1-input1sp)*(1-input2sp)*(1-input3sp);
endfunction

% 3-input AND gate truth table
% I1 I2 I3 | O
%  X  X  0 | 0
%  X  0  X | 0
%  0  X  X | 0
%  1  1  1 | 1
%%signal probability function for a 3-input AND gate
%%input1-3sp: signal probabilities of first, second and third signal respectively
%%         s: output signal probability
function s = sp3AND(input1sp, input2sp, input3sp)
  printf("AND Gate for input probabilities (%f %f %f):\n", input1sp, input2sp, input3sp)
  s = input1sp*input2sp*input3sp;
endfunction

% 3-input XOR gate truth table
% I1 I2 I3 | O
%  0  0  0 | 0
%  0  0  1 | 1
%  0  1  0 | 1
%  0  1  1 | 0
%  1  0  0 | 1
%  1  0  1 | 0
%  1  1  0 | 0
%  1  1  1 | 1
%%signal probability function for a 3-input XOR gate
%%input1-3sp: signal probabilities of first, second and third signal respectively
%%         s: output signal probability
function s = sp3XOR(input1sp, input2sp, input3sp)
  printf("XOR Gate for input probabilities (%f %f %f):\n", input1sp, input2sp, input3sp)
  s = input1sp*(1-input2sp)*(1-input3sp) + (1-input1sp)*input2sp*(1-input3sp) + (1-input1sp)*(1-input2sp)*input3sp + input1sp*input2sp*input3sp;
endfunction

% 3-input NAND gate truth table
% I1 I2 I3 | O
%  X  X  0 | 1
%  X  0  X | 1
%  0  X  X | 1
%  1  1  1 | 0
%%signal probability function for a 3-input AND gate
%%input1-3sp: signal probabilities of first, second and third signal respectively
%%         s: output signal probability
function s = sp3NAND(input1sp, input2sp, input3sp)
  printf("NAND Gate for input probabilities (%f %f %f):\n", input1sp, input2sp, input3sp)
  s = 1 - input1sp*input2sp*input3sp;
endfunction

% 3-input NOR gate truth table
% I1 I2 I3 | O
%  0  0  0 | 1
%  X  X  1 | 0
%  X  1  X | 0
%  1  X  X | 0
%%signal probability function for a 3-input NOR gate
%%input1-3sp: signal probabilities of first, second and third signal respectively
%%         s: output signal probability
function s = sp3NOR(input1sp, input2sp, input3sp)
  printf("NOR Gate for input probabilities (%f %f %f):\n", input1sp, input2sp, input3sp)
  s = (1-input1sp)*(1-input2sp)*(1-input3sp);
endfunction

% N-input OR gate truth table
% I1 I2 ... IN | O
%  0  0 ...  0 | 0
%  X  X ...  1 | 1
%  X  1 ...  X | 1
%  1  X ...  X | 1
%%signal probability function for a N-input OR gate
%%inputNsp{i}: signal probabilities of i-th input signal (1<=i<=N)
%%         s: output signal probability
function s = spOR(inputNsp)
  printf("OR Gate for input probabilities:\n")
  inputNsp
  product = 1;
  for i = 1:length(inputNsp)
    product *= (1 - inputNsp{i});
  endfor
  s = 1 - product;
endfunction

% N-input AND gate truth table
% I1 I2 ... IN | O
%  X  X ...  0 | 0
%  X  0 ...  X | 0
%  0  X ...  X | 0
%  1  1 ...  1 | 1
%%signal probability function for a N-input AND gate
%%inputNsp{i}: signal probabilities of i-th input signal (1<=i<=N)
%%         s: output signal probability
function s = spAND(inputNsp)
  printf("AND Gate for input probabilities:\n")
  inputNsp
  product = 1;
  for i = 1:length(inputNsp)
    product *= (inputNsp{i});
  endfor
  s = product;
endfunction

% N-input NOR gate truth table
% I1 I2 ... IN | O
%  0  0 ...  0 | 1
%  X  X ...  1 | 0
%  X  1 ...  X | 0
%  1  X ...  X | 0
%%signal probability function for a N-input NOR gate
%%inputNsp{i}: signal probabilities of i-th input signal (1<=i<=N)
%%         s: output signal probability
function s = spNOR(inputNsp)
  printf("NOR Gate for input probabilities:\n")
  inputNsp
  product = 1;
  for i = 1:length(inputNsp)
    product *= (1 - inputNsp{i});
  endfor
  s = product;
endfunction

% N-input NAND gate truth table
% I1 I2 ... IN | O
%  X  X ...  0 | 1
%  X  0 ...  X | 1
%  0  X ...  X | 1
%  1  1 ...  1 | 0
%%signal probability function for a N-input NAND gate
%%inputNsp{i}: signal probabilities of i-th input signal (1<=i<=N)
%%         s: output signal probability
function s = spNAND(inputNsp)
  printf("NAND Gate for input probabilities:\n")
  inputNsp
  product = 1;
  for i = 1:length(inputNsp)
    product *= (inputNsp{i});
  endfor
  s = 1 - product;
endfunction

%N-input XOR gate truth table summary
%any combination of inputs as long as
%the amount of 1s is odd will give 1
%%signal probability funct%at output
ion for a N-input XOR gate
%%inputNsp{i}: signal probabilities of i-th input signal (1<=i<=N)
%%         s: output signal probability
function s = spXOR(inputNsp)
  printf("XOR Gate for input probabilities:\n")
  inputNsp
  s = sp2XOR(inputNsp{1}, inputNsp{2});
  if (length(inputNsp) >= 3)
    for i = 3:(length(inputNsp))
      s = sp2XOR(s, inputNsp{i});
    endfor
  endif
endfunction

function s = computeEsw(outputsp, gatetype)
  printf("%s Gate switching activity for output signal probability of: %f\n", gatetype, outputsp)
  s=2*outputsp*(1-outputsp);
endfunction





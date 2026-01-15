function lab4_4

    N = 30;
    scoresI = zeros(1,N);
    
    individuals = [];
   for i=1:N 
     temp_indiv.workload = randi([0,1],2,20);
     individuals = [individuals, temp_indiv];
   endfor
   
   scoreG = zeros(1,2*100);
   
   #link the circuit 
   [elements,describeTable,nSignalsTable,nTopInputs]  = circuit('input_file.txt');
  
   for k=1:100
      k
     
      #get new individuals from genetic
       [newIndividuals, maxScore] = geneticAlgorithm(N,individuals,elements,describeTable,nSignalsTable,nTopInputs);
       scoreG(k) = maxScore;
        
        for i=1:N
          
          vec1 = newIndividuals(i).workload(1,:);
          beforeSignal =  totalProcess(vec1,elements,describeTable,nSignalsTable,nTopInputs);
          
          vec2 = newIndividuals(i).workload(2,:);
          afterSignal = totalProcess(vec2,elements,describeTable,nSignalsTable,nTopInputs);
           
           nSwitches = countSwitches(beforeSignal, afterSignal);
           scoresI(i) = nSwitches;
           
           individuals = newIndividuals;
        endfor
   endfor
   
   for k=101:200
      k
     
      #get new individuals from genetic
       [newIndividuals, maxScore] = geneticAlgorithm(N,individuals,elements,describeTable,nSignalsTable,nTopInputs);
       scoreG(k) = maxScore;
        
        for i=1:N
          
          vec1 = newIndividuals(i).workload(1,:);
          beforeSignal =  totalProcess(vec1,elements,describeTable,nSignalsTable,nTopInputs);

          vec2 = newIndividuals(i).workload(2,:);
          afterSignal = totalProcess(vec2,elements,describeTable,nSignalsTable,nTopInputs);
           
           nSwitches = countSwitches(beforeSignal, afterSignal);
           scoresI(i) = nSwitches;
           
           individuals = newIndividuals;
        endfor
   endfor
   
   printf("scoresI: \n");
   scoresI
   printf("scoresG: \n");
   scoreG
   
    x = 1:200
    y = scoreG
    plot(x, y)
    xlabel('scoreG')
    ylabel('scoreG(i)')
endfunction

function [individualsRes, maxScore] = geneticAlgorithm(N,individuals, elements,describeTable,nSignalsTable,nTopInputs)
  
      m = 0.01;  % mutation rate
  
     #step 1 seed and calculate switches 
     scores = zeros(1,N);
     for i=1:N
       vec1 = individuals(i).workload(1,:);
      beforeSignal = totalProcess(vec1,elements,describeTable,nSignalsTable,nTopInputs);
      
      vec2 = individuals(i).workload(2,:);
      afterSignal = totalProcess(vec2,elements,describeTable,nSignalsTable,nTopInputs);
      
       nSwitches = countSwitches(beforeSignal, afterSignal);
       scores(i) = nSwitches;
     endfor
     
     % select parent 
      [sortedScores, idx] = sort(scores, 'descend');
      parentIdx1 = idx(1);
      parentIdx2 = idx(2);
      maxScore = sortedScores(1); #get the max score 

      parent1_workload = individuals(parentIdx1).workload; % L x nInputs
      parent2_workload = individuals(parentIdx2).workload;
      
      % initialize population
      individualsRes = struct([]);
      individualsRes(1).workload = parent1_workload;
      individualsRes(2).workload = parent2_workload;
      
      nInputs = size(parent1_workload, 2);
      
      % Crossover
      for child = 3:N
        R = randi([1, 2]);   % random split row (1..L)
        C = randi([1, 2]);   % coin: which parent supplies first R rows
        new_workload = zeros(2, nInputs);

        if C == 1
          new_workload(1:R, :) = parent1_workload(1:R, :);
          if R < 2
            new_workload(R+1:end, :) = parent2_workload(R+1:end, :);
          endif
        else
          new_workload(1:R, :) = parent2_workload(1:R, :);
          if R < 2
            new_workload(R+1:end, :) = parent1_workload(R+1:end, :);
          endif
        endif

        individualsRes(child).workload = new_workload;
      endfor
      
      % Mutation
      for child = 3:N
        for r = 1:2
          for c = 1:nInputs
            if rand() < m
              individualsRes(child).workload(r,c) = 1 - individualsRes(child).workload(r,c);
            endif
          endfor
        endfor
      endfor
endfunction

function switchesnumber = countSwitches(signalBefore, signalAfter)
  switchesnumber = 0;
  for (i=1:size(signalBefore,2))
    if(signalBefore(i) != signalAfter(i))
      switchesnumber++;
    endif
  endfor
endfunction

function [elements,describeTable,nSignalsTable,nTopInputs]  = circuit(varargin)

  warning('off', 'all');

  #collect the elements
  elements = [];

  #collect the top inputs
  top_inputs = [];

  fid = fopen(varargin{end}, "r");

  #in case something went wrong
  if fid == -1
    error("Something went wrong opening file!");
  endif

  while ~feof(fid)
    line = fgetl(fid);
    tokens = strsplit(line," ");

    if (strcmp(tokens{1,1},'TLPINPUTS'))
      top_inputs = tokens(1,2:end);
      continue;
    endif

    tempE.type = tokens{1,1};
    tempE.outputChar = tokens(1,2);
    tempE.output = 0;
    n = size(tokens, 2);

    inputs = [];
    for i=3:n
      inputs = [inputs tokens(1,i)];
    endfor
    tempE.inputsChar = inputs;
    tempE.inputs = zeros(1,length(inputs));

    elements = [elements, tempE];
  endwhile
  
    #get the first seats for top level inputs
    nTopInputs = length(top_inputs);
  
  #link elements
  [elements,describeTable,nSignalsTable] = linkElements(elements);
  endfunction

function ResSignalsTable = totalProcess(circuitInputs,elements,describeTable,nSignalsTable,nTopInputs)
  
  #initialize the signalsTable
  signalsTable = zeros(1,nSignalsTable);

  for i=1:nTopInputs
      signalsTable(i) = circuitInputs(i);
   endfor
   
  for el=elements
    signalsTable = process(el,signalsTable);
  endfor

  ResSignalsTable = signalsTable;
 endfunction

#link elements here
function [resultELements,resultDescribeTable,nSignalsTable] = linkElements(elements)
  elementsN = size(elements,2);
  describeTable = [''];

  #put inputs to describeTable
  for i=1:elementsN
    #for every input
    for j=1:size(elements(i).inputsChar,2)
      #in case if same input
      foundSame=0;
      for token=strsplit(describeTable," ")
        if strcmp(token,elements(i).inputsChar{1,j})
          foundSame=1;
          break;
        endif
      endfor
      if(foundSame==0)
        describeTable = [describeTable ' ' elements(i).inputsChar{1,j}];
      endif
    endfor
  endfor

  describeTable = describeTable(2:end);
  #put outputs
  for i=1:elementsN

    foundSame=0;
    for token=strsplit(describeTable," ")
       if strcmp(token,elements(i).outputChar{1,1})
         foundSame=1;
         break;
       endif
    endfor

    if(foundSame==0)
        describeTable = [describeTable ' ' elements(i).outputChar{1,1}];
    endif
  endfor

  #time for indexing
  for i=1:elementsN
    #map inputs first
    for j=1:size(elements(i).inputsChar,2)
      index = 1;
      for token=strsplit(describeTable," ")
        if strcmp(token,elements(i).inputsChar{1,j})
          elements(i).inputs(j) = index;
          break;
        endif
        index++;
      endfor
    endfor

    #map output
    index=1;
    for token=strsplit(describeTable," ")
        if strcmp(token,elements(i).outputChar{1,1})
          elements(i).output=index;
          break;
        endif
        index++;
    endfor
   endfor

  #give the return values
  nSignalsTable=length(strsplit(describeTable," "));
  resultELements = elements;
  resultDescribeTable = describeTable;
endfunction

function signalTable = process(element,SignalsTable)

  temp_inputs = [];
  for in=element.inputs
    temp_inputs = [temp_inputs SignalsTable(in)];
  endfor
  temp_inputs = num2cell(temp_inputs);

  if (strcmp(element.type,'AND'))
    SignalsTable(element.output) = spAND(temp_inputs{:});
  elseif(strcmp(element.type,'NOT'))
    SignalsTable(element.output) = spNOT(SignalsTable(element.inputs(1)));
  elseif (strcmp(element.type,'OR'))
    SignalsTable(element.output) = spOR(temp_inputs{:});
  elseif (strcmp(element.type,'XOR'))
    SignalsTable(element.output) = spXOR(temp_inputs{:});
  elseif (strcmp(element.type,'NAND'))
    SignalsTable(element.output) = spNAND(temp_inputs{:});
  elseif (strcmp(element.type,'NOR'))
    SignalsTable(element.output) = spNOR(temp_inputs{:});
  elseif (strcmp(element.type,'XNOR'))
    SignalsTable(element.output) = not(spNOR(temp_inputs{:}));
  endif

  signalTable = SignalsTable;
endfunction

function res = calculate_esw(output)
  res = (2*output)*(1-output);
endfunction

function [parent1, parent2, score1,score2]=gaSelectParents(scores, population, N, L)
  best=-1; 
  sbest=-1; 
  besti=-1; 
  sbesti=-1;
  for i=1:size(scores,2)
    if(scores(1,i)>best)
     sbest=best;
     best=scores(1,i);
     sbesti=besti;
     besti=i;
    else
     if(scores(1,i)>=sbest)
     sbest=scores(1,i);
     sbesti=i;
     endif
    endif
  endfor
   parent1=gaGetWorkloadFromPopulation(N, L, population, besti);
   parent2=gaGetWorkloadFromPopulation(N, L, population, sbesti);
   score1=best;
   score2=sbest;
endfunction

function s = spOR(varargin)
  %printf("OR Gate for input probabilities:\n");
  varargin;
  product = 1;
  for i = 1:length(varargin)
    product *= (1 - varargin{i});
  endfor
  s = 1 - product;
endfunction

function s = spAND(varargin)
  %printf("AND Gate for input probabilities:\n");
  varargin;
  product = 1;
  for i = 1:length(varargin)
    product *= (varargin{i});
  endfor
  s = product;
endfunction

function s = spNOR(varargin)
  %printf("NOR Gate for input probabilities:\n");
  varargin;
  product = 1;
  for i = 1:length(varargin)
    product *= (1 - varargin{i});
  endfor
  s = product;
endfunction

function s = spNAND(varargin)
  %printf("NAND Gate for input probabilities:\n");
  varargin;
  product = 1;
  for i = 1:length(varargin)
    product *= (varargin{i});
  endfor
  s = 1 - product;
endfunction

function s = spXOR(varargin)
  %printf("XOR Gate for input probabilities:\n");
  varargin;
  s = sp2XOR(varargin{1}, varargin{2});
  if (length(varargin) >= 3)
    for i = 3:(length(varargin))
      s = sp2XOR(s, varargin{i});
    endfor
  endif
endfunction

function s=spNOT(input1sp)
 % printf("NOT Gate for input probabilities (%f):\n",input1sp);
  s = (1-input1sp);
endfunction

function s = sp2XOR(p, q)
  s = p*(1-q) + (1-p)*q;
endfunction

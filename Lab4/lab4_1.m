  function lab4_1
    inputs = []; #maybe change to random
    circuit( round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)), round(mod(rand(),2)),'input_file.txt');
  endfunction
  
  function circuit(varargin)
    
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
      tempE.markedInputs = zeros(1,length(inputs));

      elements = [elements, tempE];
    endwhile

    #link elements
    [elements,describeTable,nSignalsTable] = linkElements(elements);

    #initialize the signalsTable
    signalsTable = zeros(1,nSignalsTable);

    #get the first seats for top level inputs
    nTopInputs=length(top_inputs);

    #initialize the top inputs
    for i=1:nTopInputs
      signalsTable(i) = varargin{i};
    endfor

    scores = [];

    #loop here
    for i=1:2000

      for el=elements
        signalsTable = process(el,signalsTable);
      endfor

      signalBefore = signalsTable; #get the signals before here

      #clear the signals table
      signalsTable = zeros(1,nSignalsTable);

      #fill with new workload
      for i = 1:nTopInputs
          signalsTable(i) = round(mod(rand(),2));
      end

      for el=elements
        signalsTable = process(el,signalsTable);
      endfor

      signalAfter = signalsTable;

      #need to check here
      nSwitches = countSwitches(signalBefore, signalAfter);

      #put the score to scores
      scores = [scores nSwitches];
    endfor
    
    #plot here
    figure(1);
    x = 1:2000
    y = scores
    plot(x, y)
    xlabel('Individual i')
    ylabel('# of switches')
    title('Αριθμός Switches ανά Individual')
    grid on;
    
    
      # Υπολογισμός Στατιστικών
      M = mean(scores);
      V = var(scores);
      S = std(scores);

      # Εκτύπωση αποτελεσμάτων (όπως στην εικόνα)
        printf("\nMean = %.3f\n", M);
        printf("Variance = %.3f\n", V);
         
         figure(2);
        min_score = floor(min(scores));
        max_score = ceil(max(scores));
        bins = min_score-0.5 : 1 : max_score+0.5;
        
          # Δημιουργία ιστογράμματος
          [n, xout] = hist(scores, bins);
          
          
        # Εμφάνιση των μπαρών του ιστογράμματος
        bar(xout, n, 'hist');
        hold on; # Κρατάμε το plot για να βάλουμε την καμπύλη
        
        # Δημιουργία σημείων για την καμπύλη της κανονικής κατανομής
        x_norm = linspace(min_score, max_score, 100);
        
        # Υπολογισμός της συνάρτησης πυκνότητας πιθανότητας (PDF) της κανονικής κατανομής
        # Σημείωση: Το ιστόγραμμα δείχνει ΠΛΗΘΟΣ, όχι πιθανότητα.
        # Πρέπει να την κλιμακώσουμε για να ταιριάζει στο ύψος του ιστογράμματος.
        # Το ύψος της κανονικής καμπύλης κλιμακώνεται: (ΠΛΗΘΟΣ ΣΥΝΟΛΙΚΩΝ ΔΕΙΓΜΑΤΩΝ * ΕΥΡΟΣ BIN * PDF)
        # Το εύρος των bins είναι 1, οπότε: N * 1 * normpdf(x, M, S)
        N_total = length(scores);
        y_norm = N_total * 1 * normpdf(x_norm, M, S);
        
        # Σχεδίαση της καμπύλης
         plot(x_norm, y_norm, 'r-', 'LineWidth', 2);
         
        
        # Σχεδίαση της διακεκομμένης γραμμής του μέσου όρου
         plot([M M], [0 max(n)], 'k--', 'LineWidth', 2);
        
        # Προσθήκη κειμένου για τον μέσο όρο πάνω από τη γραμμή
          text(M, max(n), [' Mean' sprintf('\n %.3f', M)], 'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom');
         
        # Τίτλοι και ετικέτες
          title('Ιστόγραμμα # of Switches και Κανονική Κατανομή');
          xlabel('# of Switches');
          ylabel('Πλήθος από individuals'); # 'Πλήθος ατόμων' ή 'Παρατηρήσεων'
          grid on
          hold off;
            
            
      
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

  function switchesnumber = countSwitches(signalBefore, signalAfter)
    switchesnumber = 0;
    for (i=1:size(signalBefore,2))
      if(signalBefore(i) != signalAfter(i))
        switchesnumber++;
      endif
    endfor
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

  function s = sp2XOR(p, q)
    s = p*(1-q) + (1-p)*q;
  endfunction

  function s=spNOT(input1sp)
   % printf("NOT Gate for input probabilities (%f):\n",input1sp);
    s = (1-input1sp);
  endfunction
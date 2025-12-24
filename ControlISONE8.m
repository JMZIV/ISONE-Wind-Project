%% Data Loading
%Load Casefile
mpc = loadcase('ISONECaseFile'); 

%Transition Probability Matrix, see page 53 -> Integer = number of periods
transmat = 96;

%Get the Load Profile
profiles = getprofiles('Load_ProfileControl');

%Extra Generator Data (MinUp/MinDown, Renewables)
xgd = loadxgendata('ExtraGeneratorData', mpc);

%Wind


%% Solving Problem
%Define Options
mpopt = mpoption('verbose', 0); %0->no info, 1->little info
mpopt = mpoption(mpopt, 'model', 'DC'); %DC Approximation

%Solve
mdi = loadmd(mpc, transmat, xgd, [], [], profiles);
mdo = most(mdi, mpopt);

%% Save Results
%RESULTS YAYAYAYAYAYAYYAYA
save('ControlResults.mat', 'mdo');


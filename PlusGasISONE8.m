%% Data Loading
%Load Casefile
mpc = loadcase('ISONECaseFilePlusGas'); 

%Transition Probability Matrix, see page 53 -> Integer = number of periods
transmat = 96;

%Get the Load Profile
profiles = getprofiles('Load_Profile2030Extreme');

%Extra Generator Data (MinUp/MinDown, Renewables)
xgd = loadxgendata('ExtraGeneratorDataPlusGas', mpc);


%% Solving Problem
%Define Options
mpopt = mpoption('verbose', 1); %0->no info, 1->little info
mpopt = mpoption(mpopt, 'model', 'DC'); %DC Approximation

%Solve
mdi = loadmd(mpc, transmat, xgd, [], [], profiles);
mdo = most(mdi, mpopt);

%% Save Results
%RESULTS YAYAYAYAYAYAYYAYA
save('PlusGasResults2030Extreme.mat', 'mdo');



%% Data Loading
%Load Casefile
mpc = loadcase('ISONECaseFile'); 

%Transition Probability Matrix, see page 53 -> Integer = number of periods
transmat = 96;

%Get the Load Profile


%Extra Generator Data (MinUp/MinDown, Renewables)
xgd = loadxgendata('ExtraGeneratorData', mpc);

%Wind
[iwind, mpc, xgd] = addwind('OffshoreWindIncandSouthCoastWind', mpc, xgd);

%Get Profiles
profiles = getprofiles('Offshore_Wind_Profile75percent', iwind);
profiles = getprofiles('Load_Profile2030Plus', profiles);

%% Solving Problem
%Define Options
mpopt = mpoption('verbose', 1); %0->no info, 1->little info
mpopt = mpoption(mpopt, 'model', 'DC'); %DC Approximation

%Solve
mdi = loadmd(mpc, transmat, xgd, [], [], profiles);
mdo = most(mdi, mpopt);

%% Save Results
%RESULTS YAYAYAYAYAYAYYAYA
save('75percentPlusWindResults2030Plus.mat', 'mdo');





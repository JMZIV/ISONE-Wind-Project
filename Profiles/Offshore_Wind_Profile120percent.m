function windprofile = Offshore_Wind_Profile120percent
%   Offshore wind capacity factor = 40.7%
%   Onshore wind capacity factor = 35.4%
%   “New England 2030 Power System Study.” Accessed: Dec. 09, 2025. 
%   [Online]. Available: 
%   https://www.iso-ne.com/static-assets/documents/committees/comm_wkgrps/prtcpnts_comm/pac/reports/2010/economicstudyreportfinal_022610.pdf
%‌
%   MOST
%   Copyright (c) 2015-2024, Power Systems Engineering Research Center (PSERC)
%   by Ray Zimmerman, PSERC Cornell
%
%   This file is was made by Joseph Zoller based off of ex_wind_profile_d

%% define constants
[GEN_BUS, PG, QG, QMAX, QMIN, VG, MBASE, GEN_STATUS, PMAX, PMIN, ...
    MU_PMAX, MU_PMIN, MU_QMAX, MU_QMIN, PC1, PC2, QC1MIN, QC1MAX, ...
    QC2MIN, QC2MAX, RAMP_AGC, RAMP_10, RAMP_30, RAMP_Q, APF] = idx_gen;
[CT_LABEL, CT_PROB, CT_TABLE, CT_TBUS, CT_TGEN, CT_TBRCH, CT_TAREABUS, ...
    CT_TAREAGEN, CT_TAREABRCH, CT_ROW, CT_COL, CT_CHGTYPE, CT_REP, ...
    CT_REL, CT_ADD, CT_NEWVAL, CT_TLOAD, CT_TAREALOAD, CT_LOAD_ALL_PQ, ...
    CT_LOAD_FIX_PQ, CT_LOAD_DIS_PQ, CT_LOAD_ALL_P, CT_LOAD_FIX_P, ...
    CT_LOAD_DIS_P, CT_TGENCOST, CT_TAREAGENCOST, CT_MODCOST_F, ...
    CT_MODCOST_X] = idx_ct;

windprofile = struct( ...
    'type', 'mpcData', ...
    'table', CT_TGEN, ...
    'rows', 1, ...
    'col', PMAX, ...
    'chgtype', CT_REL, ...
    'values', [] );
%Percent of Pmax Wind Generation
windprofile.values(:, :, 1) = [
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
0.4884;
];



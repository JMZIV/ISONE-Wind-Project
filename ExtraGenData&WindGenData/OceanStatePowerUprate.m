function mpc = OceanStatePowerUprate
%   Data for Ocean State Power Uprate 650MW Natural Gas Installation in RI
%   Please see CASEFORMAT for details on the case file format.
%
%   This file was made by Joseph Zoller
%   Based off of Generator_34 NGA4 Generator from ISONE 8-Node System
%   MIGHT BE UNUSED


%% MATPOWER Case Format : Version 2
mpc.version = '2';


%% generator data at RI
%	bus	Pg	Qg	Qmax	Qmin	Vg	mBase	status	Pmax	Pmin	Pc1	Pc2	Qc1min	Qc1max	Qc2min	Qc2max	ramp_agc	ramp_10	ramp_30	ramp_q	apf
mpc.gen = [
5	130	0	0	0	1	100	1	650	130	0	0	0	0	0	0	400	400	400	400	0;
];

%% generator cost data
%	1	startup	shutdown	n	x1	y1	...	xn	yn
%	2	startup	shutdown	n	c(n-1)	...	c0
mpc.gencost = [
2	76560.21	0	3	0.00292	57	610.84;
];

%MinUp&MinDown
xgd_table.data = [
1	1	12	12	0	9999	0	9999	0	0	0	9999	0	9999;
];
function slices = prepare_slices()

% prepare all the slices we're intrested in template matching for

% Coronal slices: 1-15
% Axial slices: 16-37

% C 1-4, A 16 (1) 
L_cog_eval = {'Mittens','Matches','Fruit Bowl','Balloons & Dumbbell','Propeller'};
C_cog_eval = {{170,174,178,182,186,190},{136,140,144,148,152},{116,120,124,128,132},{76,80,84,88,92}};
A_cog_eval = {{22,26,30,34}};

% C 5-6, A 17-18 (2-3)
L_ling_proc = {'Rail Shot Coronal','Four Leaf Clover','Ice','Mushroom'};
C_ling_proc = {{134,138,142,146,150,154},{46,52,60,68,76,84,92,100}};
A_ling_proc = {{64,68,72,76,80},{34,38,42,46,50,54}};

% A 19-22 (4-7)
L_int_attn = {'Pizza Slice','Snail','Crab','Peanuts'};
A_int_attn = {{136,128,120,116},{100,104,108,112},{24,32,40,48},{72,78,82,86,90}};

% C 7-8, A 23-24 (8-9)
L_ext_attn = {'Jumping Jack','Cherries','Split Avocado','Gaming Controller'};
C_ext_attn = {{136,144,152,160},{114,108,102,96}};
A_ext_attn = {{118,108,98,88,78},{38,42,46,50}};

% C 9, A 25-26 (10-11)
L_init = {'Champagne Flutes','Light Bulb','Maple Leaf'};
C_init = {{52,57,62,67,72}};
A_init = {{126,136,146},{132,127,122,117,112}};

% C 10-11, A 27-28 (12-13)
L_resp = {'Bat Wing','Parachute','Butterfly Wing','Lobster Claw'};
C_resp = {{116,126,136,146},{120,115,110,105,100}};
A_resp = {{144,134,124,114},{56,52,48,44}};

% C 12-14, A 29-31 (14-16)
L_dmn = {'Lemon vs Potato','Headlights vs Eggs In a Nest','Flying Seagull vs Penguin','Tripod vs Kitten','Mandibles vs Laughing Clown','Angel Wings vs Flower'};
C_dmn = {{148,153,158,163},{112,116,120,124,128},{40,50,60,70,80,90}};
A_dmn = {{66,76,86,96,106},{25,30,35,40},{52,62,72,82,92}};

% A 32-33 (17-18)
L_aud = {'Headphones','Ear Buds'};
A_aud = {{50,60,70,80,90,100},{45,50,55,60,65}};

% A 34-36 (19-21)
L_aar = {'Frog & Golf','Flames','Bowling Ball'};
A_aar = {{100,110,120,130,140},{65,75,85,95},{54,58,62,66,70}};

% C 15, A 37 (22)
L_fvf = {'T-Shirt','Blue Eyes'};
C_fvf = {{37,42,47,52,57}};
A_fvf = {{57,62,67,72,77}};

slices(9) = struct();

slices(1).N = {'Re-Evaluation'};
slices(1).L = L_cog_eval;
slices(1).C = C_cog_eval;
slices(1).A = A_cog_eval;

slices(2).N = {'Language'};
slices(2).L = L_ling_proc;
slices(2).C = C_ling_proc;
slices(2).A = A_ling_proc;

slices(3).N = {'Maintaining Internal Attention'};
slices(3).L = L_int_attn;
slices(3).C = [];
slices(3).A = A_int_attn;

slices(4).N = {'Multiple Demand'};
slices(4).L = L_ext_attn;
slices(4).C = C_ext_attn;
slices(4).A = A_ext_attn;

slices(5).N = {'Initiation'};
slices(5).L = L_init;
slices(5).C = C_init;
slices(5).A = A_init;

slices(6).N = {'Somatomotor'};
slices(6).L = L_resp;
slices(6).C = C_resp;
slices(6).A = A_resp;

slices(7).N = {'Default Mode B vs Default Mode A'};
slices(7).L = L_dmn;
slices(7).C = C_dmn;
slices(7).A = A_dmn;

slices(8).N = {'Auditory Perception'};
slices(8).L = L_aud;
slices(8).C = [];
slices(8).A = A_aud;

slices(9).N = {'Somatosensory Integration'};
slices(9).L = L_aar;
slices(9).C = [];
slices(9).A = A_aar;

slices(10).N = {'Peripheral vs Central Visual Processing'};
slices(10).L = L_fvf;
slices(10).C = C_fvf;
slices(10).A = A_fvf;

end



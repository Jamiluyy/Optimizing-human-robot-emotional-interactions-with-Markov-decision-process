clc;  close all;
% tic
J = RewardSARtotal();
N = NextStateSARtotal();
T = TransProbSAR2();
Td1 = TransProbSAR3mu_d1();
Td2 = TransProbSAR3mu_d2();
Td3 = TransProbSAR3mu_d3();
Tg1 = TransProbSAR3mu_g1();
Tg2 = TransProbSAR3mu_g2();
Tg3 = TransProbSAR3mu_g3();
Tnoop = TransProbSAR3mu_noop();
gamma = 0.95; 
V = J;
P = V;
itr = 0;
err = 1e2;
v = zeros(1,192); % 192 is the number of next states
while (abs(err)>1e-6)
    Vp = V;
    for i = 1:length(J)
        for k = 1:192 % 576  
            v(k) = V(N(i,k));
        end
        S = index2SSARtotal(i);
        xhH = S(1);xhT = S(2);xhE = S(3);xhM = S(4);xbH = S(5);xbT = S(6);xbE = S(7);xbM = S(8);xa = S(9);xo = S(10);
        d1 = S(11);d2 = S(12);d3 = S(13);g1 = S(14);g2 = S(15);g3 = S(16);
        ie = S2indexSAR2([xhH xhT xhE xhM xbH xbT xbE xbM xa xo]);
        id = S2indexSAR3([d1 d2 d3 g1 g2 g3]);
        V(i) = vcalcSARtotal(gamma,v,Td1(id,:),Td2(id,:),Td3(id,:),Tg1(id,:),Tg2(id,:),Tg3(id,:),Tnoop(id,:),T(ie,:),J(i));
    end
    itr = itr+1   % final iteration 418
    err = norm(V-Vp);  %final error 9.4497e-07
end
for j = 1:length(J)
    for k = 1:192 % 576 
        v(k) = V(N(j,k));
    end
    S = index2SSARtotal(j);
    xhH = S(1);xhT = S(2);xhE = S(3);xhM = S(4);xbH = S(5);xbT = S(6);xbE = S(7);xbM = S(8);xa = S(9);xo = S(10);
    d1 = S(11);d2 = S(12);d3 = S(13);g1 = S(14);g2 = S(15);g3 = S(16);
    je = S2indexSAR2([xhH xhT xhE xhM xbH xbT xbE xbM xa xo]);
    jd = S2indexSAR3([d1 d2 d3 g1 g2 g3]);
     P(j) = pcalcSARtotal(gamma,v,Td1(jd,:),Td2(jd,:),Td3(jd,:),Tg1(jd,:),Tg2(jd,:),Tg3(jd,:),Tnoop(jd,:),T(je,:),J(j));
end
save('PSARtotal','P');
save('VSARtotal','V');  
% tT=toc
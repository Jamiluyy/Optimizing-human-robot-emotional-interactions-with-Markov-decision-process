function P = pcalcSARtotal(gamma,v,Td1,Td2,Td3,Tg1,Tg2,Tg3,Tnoop,T,J)
u = zeros(11,1); % total number of asctions is 11
for q = 1:4
    u(q) = J + gamma*sum(v(1+(q-1)*32:q*32).*T(1+(q-1)*32:q*32));
end
w = 30;
u(5) = J + gamma*sum(v(129:192).*Td1) -w;
u(6) = J + gamma*sum(v(129:192).*Td2) -w;
u(7) = J + gamma*sum(v(129:192).*Td3) -w;
u(8) = J + gamma*sum(v(129:192).*Tg1) -w;
u(9) = J + gamma*sum(v(129:192).*Tg2) -w;
u(10) = J + gamma*sum(v(129:192).*Tg3) -w;
u(11) = J + gamma*sum(v(129:192).*Tnoop);
P = findmaxtotal(u);
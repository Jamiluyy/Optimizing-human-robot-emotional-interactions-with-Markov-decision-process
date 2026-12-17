clc; close all;
% tic
load('PSARtotal.mat');
% J = RewardSARtotal();
N = NextStateSARtotal();
T = TransProbSAR2();
Td1 = TransProbSAR3mu_d1();
Td2 = TransProbSAR3mu_d2();
Td3 = TransProbSAR3mu_d3();
Tg1 = TransProbSAR3mu_g1();
Tg2 = TransProbSAR3mu_g2();
Tg3 = TransProbSAR3mu_g3();
Tnoop = TransProbSAR3mu_noop();
% S = [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]; %initial state (xhH,xhT,xhE,xhM,xbH,xbT,xbE,xbM,xa,xo,d1,d2,d3,g1,g2,g3) 
S = [0 1 0 1 0 0 0 0 0 2 0 0 0 0 0 0];
k = 20; % no of decision epochs
p = 1;
pt = 1;
nextstate = zeros(k,16);
nextstate(1,:) = S;
V = zeros(k,1);
% for q = 1:10
%     if (q>3) && (q<13)
%         S(10) = 1;
%     elseif (q>=13)
%         S(10) = 2;
%     end
%     i = S2indexSARtotal(S);
%     pt = pt*p;
% %     if q == 1
% %         V(q) = J(i);
% %     else
% %         V(q) = J(i) + V(q-1)*pt;
% %     end
%     a = P(i);
%     % f = findmaxtotal(T(ie,:));
%     f = findmaxtotal(T(ie,1+(a-1)*32:a*32));
%     S = index2SSARtotal(N(ie,(a-1)*32+f));  
%     p = T(ie,f);
%     nextstate(q+1,:) = S;
% end
% end of the emotions

for q = 1:k
    i = S2indexSARtotal(S);
    ie = S2indexSAR2(S(1:10));
    id = S2indexSAR3(S(11:16));
    pt = pt*p;
%     if q == 1
%         V(q) = J(i);
%     else
%         V(q) = J(i) + V(q-1)*pt;
%     end
    a = P(i);
    if a==5
        f = findmaxtotal(Td1(id,:));
        S = index2SSARtotal(N(i,128+f));
        p = Td1(id,f);
    elseif a==6
        f = findmaxtotal(Td2(id,:));
        S = index2SSARtotal(N(i,128+f));
        p = Td2(id,f);
    elseif a==7
        f = findmaxtotal(Td3(id,:));
        S = index2SSARtotal(N(i,128+f));
        p = Td3(id,f);
    elseif a==8
        f = findmaxtotal(Tg1(id,:));
        S = index2SSARtotal(N(i,128+f));
        p = Tg1(id,f);
    elseif a==9
        f = findmaxtotal(Tg2(id,:));
        S = index2SSARtotal(N(i,128+f));
        p = Tg2(id,f);
    elseif a==10
        f = findmaxtotal(Tg3(id,:));
        S = index2SSARtotal(N(i,128+f));
        p = Tg3(id,f);
    elseif a==11
        f = findmaxtotal(Tnoop(id,:));
        S = index2SSARtotal(N(i,128+f));
        p = Tnoop(id,f);
    else
        f = findmaxtotal(T(ie,1+(a-1)*32:a*32));
        S = index2SSARtotal(N(i,(a-1)*32+f));  
        p = T(ie,f);
    end
    if q==5
        S(10) = 0;
    end
    if q==12
        S(10) = 1;
    end
    nextstate(q+1,:) = S;
end
% end of drives

figure(1)
subplot(212)
plot([0;nextstate(:,1)],'linewidth',2);
hold on;
plot([0;nextstate(:,2)],'.-g','linewidth',2);
plot([0;nextstate(:,3)],':r','linewidth',2);
plot([0;nextstate(:,4)],'*c--','linewidth',2);
grid on;
legend('xhH','xhT','xhE','xhM')
xlabel('Number of Decision Epochs')
ylabel('Human Emotions')
% title('Human Emotions')

subplot(211)
plot(nextstate(:,5),'linewidth',2);
hold on;
plot(nextstate(:,6),'.-g','linewidth',2);
plot(nextstate(:,7),':r','linewidth',2);
plot(nextstate(:,8),'*c--','linewidth',2);
grid on;
legend('xbH','xbT','xbE','xbM')
xlabel('Number of Decision Epochs')
ylabel('Robot Emotions')
% title('Robot Emotions')

figure(2)
% sgtitle('Attention Level against Presence of other humans')
subplot(211)
plot(nextstate(:,9),'linewidth',2);
grid on;
xlabel('Number of Decision Epochs')
ylabel('Attention Level')
subplot(212)
plot(nextstate(:,10),'linewidth',2);
grid on;
xlabel('Number of Decision Epochs')
ylabel('Other Humans')

% State trajectories
figure(3)
sgtitle('State trajectories')
subplot(321)
plot(nextstate(:,11),'o--','linewidth',2);
grid on;
xlabel('Number of Decision Epochs')
ylabel('d_1')
subplot(323)
plot(nextstate(:,12),'o--','linewidth',2);
grid on;
xlabel('Number of Decision Epochs')
ylabel('d_2')
subplot(325)
plot(nextstate(:,13),'o--','linewidth',2);
grid on;
xlabel('Number of Decision Epochs')
ylabel('d_3')
subplot(322)
plot(nextstate(:,14),'s--','linewidth',2);
grid on;
xlabel('Number of Decision Epochs')
ylabel('\Gamma_1')
subplot(324)
plot(nextstate(:,15),'s--','linewidth',2);
grid on;
xlabel('Number of Decision Epochs')
ylabel('\Gamma_2')
subplot(326)
plot(nextstate(:,16),'s--','linewidth',2);
grid on;
xlabel('Number of Decision Epochs')
ylabel('\Gamma_3')

% figure(4)
% plot(J);
% td = toc
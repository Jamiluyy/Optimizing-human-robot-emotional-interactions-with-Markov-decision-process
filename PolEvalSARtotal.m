clc;close all;
load('PSARtotal.mat');
y = zeros(1,11);
for i = 1:length(y)
    y(i) = length(indexlist(P,i));
end
figure(1)
bar(y)
xticks([1 2 3 4 5 6 7 8 9 10 11])
xticklabels({'e1','e2','e3','e4','\mu_d_1','\mu_d_2','\mu_d_3','\mu_g_1','\mu_g_2','\mu_g_3','\mu_n_o_o_p'})
xlabel('Optimal Actions in the MDP Policy');
ylabel('Number of States')
% sgtitle('Histogram of the optimal policy')

a1 = indexlist(P,7);       %action investigate in policy, whats the value of that action with optimal policy in P
St = zeros(length(a1),16);  % store all the possible states corresponding to policy a1 
for j = 1:length(a1)        % by changing from 1-12 it means the selection is from xhH to mu_noop in order
    St(j,:) = index2SSARtotal(a1(j));
end
figure(2)
% sgtitle('Value of state variables in the states where noop is optimal action')
subplot(441)
plot(St(:,1),'LineWidth',1.2)
ylabel('x_h_H')
subplot(442)
plot(St(:,2),'LineWidth',1.2)
ylabel('x_h_T')
subplot(443)
plot(St(:,3),'LineWidth',1.2)
ylabel('x_h_E')
subplot(444)
plot(St(:,4),'LineWidth',1.2)
ylabel('x_h_M')
subplot(445)
plot(St(:,5),'LineWidth',1.2)
ylabel('x_b_H')
subplot(446)
plot(St(:,6),'LineWidth',1.2)
ylabel('x_b_T')
subplot(447)
plot(St(:,7),'LineWidth',1.2)
ylabel('x_b_E')
subplot(448)
plot(St(:,8),'LineWidth',1.2)
ylabel('x_b_M')
subplot(449)
plot(St(:,9),'LineWidth',1.2)
ylabel('x_a')
subplot(4, 4, 10)
plot(St(:,10),'LineWidth',1.2)
ylabel('x_o')
subplot(4, 4 ,11)
plot(St(:,11),'LineWidth',1.2)
ylabel('d_1')
subplot(4, 4, 12)
plot(St(:,12),'LineWidth',1.2)
ylabel('d_2')
subplot(4, 4, 13)
plot(St(:,13),'LineWidth',1.2)
ylabel('d_3')
subplot(4, 4, 14)
plot(St(:,14),'LineWidth',1.2)
ylabel('g_1')
subplot(4, 4, 15)
plot(St(:,15),'LineWidth',1.2)
ylabel('g_2')
subplot(4, 4, 16)
plot(St(:,16),'LineWidth',1.2)
ylabel('g_3')
% foe x-label
han = axes(gcf,'visible','off'); 
han.XLabel.Visible='on';
xlabel(han,'Number of States');
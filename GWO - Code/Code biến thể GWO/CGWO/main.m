clear; clc;

SearchAgents_no = 30; 
Max_iter = 500;        
dim = 10;              
lb = -100;             
ub = 100;      

fobj = @(x) sum(x.^2);

disp('Đang chạy thuật toán Chaotic GWO...');
[Best_Score, Best_Pos, Convergence_curve] = CGWO(SearchAgents_no, Max_iter, lb, ub, dim, fobj);

disp(['Giá trị tối ưu tìm được: ', num2str(Best_Score)]);
disp('Vị trí tối ưu (Best Position):');
disp(Best_Pos);

figure;
plot(Convergence_curve, 'LineWidth', 2);
title('Đồ thị hội tụ của Chaotic GWO');
xlabel('Vòng lặp (Iteration)');
ylabel('Giá trị hàm mục tiêu (Fitness)');
grid on;
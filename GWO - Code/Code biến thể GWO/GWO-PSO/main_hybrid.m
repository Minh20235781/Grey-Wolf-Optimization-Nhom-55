clear; clc;

SearchAgents_no = 30;  
Max_iter = 500;        
dim = 10;               
lb = -10; ub = 10;     

fobj = @(x) sum(x.^2);

disp('Đang chạy Hybrid GWO-PSO...');
[Best_Score, Best_Pos, Curve] = GWO_PSO(SearchAgents_no, Max_iter, lb, ub, dim, fobj);

disp(['Giá trị tối ưu: ', num2str(Best_Score)]);
plot(Curve, 'r-', 'LineWidth', 2);
title('Biểu đồ hội tụ Hybrid GWO-PSO');
xlabel('Vòng lặp'); ylabel('Fitness');
grid on;
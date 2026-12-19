%%%.....Newton Method.....%%%
function newton_optimization()
  %%
  %%%.....Equations.....%%%
    f = @(Landa) Landa.^5 + 3*Landa.^2 - 2*Landa .* exp(0.5*Landa);
    df = @(Landa) 5*Landa.^4 + 6*Landa - 2*exp(0.5*Landa) - Landa.*exp(0.5*Landa);

%%
%%%.....Variables.....%%%
    Landa0 = 1;
    nMaxs = [5, 10, 15];
    
%%%.....For Range [-1,1].....%%%
    disp('Range : [-1 ,1]');
    epsilons1 = 10.^(-2:-1:-8);
    solve_for_range(-1, 1, epsilons1, nMaxs, Landa0, f, df);
    movefile('newton_results.xlsx', 'newton_results_-1_to_1.xlsx');
    
%%%.....For Range [0,4].....%%%
    disp('Range : [4 ,0]');
    epsilons2 = 10.^(-3:-1:-6);
    solve_for_range(0, 4, epsilons2, nMaxs, Landa0, f, df);
    movefile('newton_results.xlsx', 'newton_results_0_to_4.xlsx');
end

function solve_for_range(a, b, epsilons, nMaxs, Landa0, f, df)
    results = {};
    row = 1;
    for nMax = nMaxs
        fprintf('\nnMax = %d\n', nMax);
        for epsilon = epsilons
            [result, numfunc, condition, f_values, df_values] = newton_method(Landa0, epsilon, nMax, a, b, f, df);
            if ~isempty(result)
                fprintf('epsilon = %.0e, Landa = %.8f, call functions = %d, Condition: %s\n', epsilon, result, numfunc, condition);
                fprintf('f(Landa) values: ');
                fprintf('%.4e ', f_values);
                fprintf('\nf''(Landa) values: ');
                fprintf('%.4e ', df_values);
                fprintf('\n');
                results{row, 1} = epsilon;
                results{row, 2} = result;
                results{row, 3} = numfunc;
                results{row, 4} = condition;
                results{row, 5} = f_values(end);
                results{row, 6} = df_values(end);
            else
                fprintf('epsilon = %.0e, No convergence with %d callfunc, Condition: %s\n', epsilon, numfunc, condition);
                fprintf('f(Landa) values: ');
                fprintf('%.4e ', f_values);
                fprintf('\nf''(Landa) values: ');
                fprintf('%.4e ', df_values);
                fprintf('\n');
                results{row, 1} = epsilon;
                results{row, 2} = NaN;
                results{row, 3} = numfunc;
                results{row, 4} = condition;
                results{row, 5} = NaN;
                results{row, 6} = NaN;
            end
            row = row + 1;
        end
    end
    
    % Write results to Excel
    headers = {'Epsilon', 'Lambda', 'Function Calls', 'Condition', 'Final f(Lambda)', 'Final f''(Lambda)'};
    xlswrite('newton_results.xlsx', headers, 'Sheet1', 'A1');
    xlswrite('newton_results.xlsx', results, 'Sheet1', 'A2');
end

function [Landa, n, condition, f_values, df_values] = newton_method(Landa0, epsilon, nMax, a, b, f, df)
    Landa = Landa0;
    condition = '';
    f_values = [];
    df_values = [];
    for n = 1:nMax
        f_Landa = f(Landa);
        df_Landa = df(Landa);
        
        f_values = [f_values, f_Landa];
        df_values = [df_values, df_Landa];
        
        if abs(f_Landa) < epsilon
            condition = 'f(Landa) < epsilon';
            return;
        end
        if abs(df_Landa) < epsilon
            Landa = [];
            condition = 'df(Landa) < epsilon';
            return;
        end
        Landa_i = Landa - f_Landa/df_Landa;
        if abs(Landa_i - Landa) < epsilon
            Landa = Landa_i;
            condition = '|Landa_i - Landa| < epsilon';
            return;
        end
        if Landa_i < a || Landa_i > b
            Landa = [];
            condition = 'Landa out of range';
            return;
        end
        Landa = Landa_i;
    end
    Landa = [];
    condition = 'Max iterations reached';
end

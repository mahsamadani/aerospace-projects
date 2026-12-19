# Engineering optimization

Graduate coursework · Fall 2024

## Final project

[Supersonic airfoil optimization](supersonic-airfoil-optimization/)

## Literature study

[Static stability margin in truss-braced-wing design](tbw-stability-literature-study/)

## Numerical exercises

| Exercise | Topic | Public material |
| --- | --- | --- |
| 1 | One-variable Newton and quadratic interpolation | [Scripts](exercises/scalar-search/) compare convergence tolerances and evaluation counts over two intervals. |
| 2 | Multivariable simplex optimization | Extended the course simplex example with expansion, contraction, and convergence checks. Compared evaluation counts for different parameters. |
| 3 | Newton and quasi-Newton methods | [Scripts](exercises/gradient-methods/) solve a two-variable example and compare convergence using analytic gradient and Hessian terms. |
| 4 | Airfoil noise regression | [airfoil_noise_network.m](exercises/airfoil-noise/airfoil_noise_network.m) compares feed-forward network sizes and training algorithms. The script expects the course-provided `DataSet.xlsx`. |
| 5 | Taguchi experimental design | [taguchi_analysis.m](exercises/taguchi-design/taguchi_analysis.m) and [factor_settings.csv](exercises/taguchi-design/factor_settings.csv) accompany the 13-factor, three-level study of a modified Rastrigin-type function. |

Run MATLAB scripts from their respective directories. The airfoil noise exercise uses Deep Learning Toolbox. The Taguchi script reads the 27-run design matrix exported as CSV. The objective formula is preserved from the submission.

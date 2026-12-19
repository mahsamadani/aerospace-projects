# Flight parameter estimation and measurement

Graduate coursework · Spring 2024

## Final project

[Boeing 747-200 aerodynamic and control-parameter estimation](b747-parameter-estimation/)

## Coursework exercises

| Exercise | Topic | Public material |
| --- | --- | --- |
| 1 | Flight equations and parameter definitions | Summary of how the measurement variables enter the model equations. |
| 2 | International Standard Atmosphere | [ISA.m](exercises/standard-atmosphere/ISA.m) computes atmosphere properties for comparison with reference tables. |
| 3 | Airspeed and altitude calibration | [calibration.m](exercises/sensor-calibration/calibration.m) evaluates position error in the airspeed and altitude examples. |
| 4 | Graphical lift and drag coefficient estimation | The exercise derives and plots coefficient relationships from course-provided measurements. |
| 5 | Drag-polar parameter estimation and sensitivity | The graphical and nondimensional studies compare estimates while varying weight and speed. |
| 6 | Flight-parameter identification | A coursework translation of a Fortran reference workflow examined iterative parameter estimation. |
| 7 | Least-squares filters, orders 0–3 | [HW7.m](exercises/least-squares/HW7.m) evaluates the fitting-and-filtering example. |
| 7.1–7.3 | Polynomial cases with different estimator orders | [polynomial_filters.m](exercises/least-squares/polynomial_filters.m) accompanies the three reported test cases. |
| 7.4 | Noise sensitivity | Monte Carlo comparisons examine noise, fit error, and truncation effects. |
| 7.5 | Recursive least squares | Worked examples compare recursive estimates at different filter orders. |
| 8 | Scalar Kalman and least-squares comparison | [HW8.m](exercises/kalman/HW8.m) compares a zero-order filter against least squares. |
| 9–11 | Kalman filters at several orders | [HW9.m](exercises/kalman/HW9.m), [HW10.m](exercises/kalman/HW10.m), and [HW11.m](exercises/kalman/HW11.m) contain the archived coursework calculations. |
| 12 | Discrete-time estimation | Coursework translation of a Fortran filtering example. |

Run the linked scripts from their respective directories in MATLAB. The symbolic least-squares example uses Symbolic Math Toolbox. Some noise-generation examples use `awgn` from Communications Toolbox. Cases using course-provided data or reference implementations are represented by summaries.

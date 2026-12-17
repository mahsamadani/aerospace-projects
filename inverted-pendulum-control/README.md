# Single and double inverted-pendulum control

Academic coursework · 2021

I derived the nonlinear dynamics of cart-mounted single and double inverted pendulums, linearized them about the upright equilibrium, and designed state-feedback controllers by pole placement. I modeled the pendulum and motor dynamics in Simulink and used the resulting simulations to examine the response to initial deviations.

| System | Linear states | Target closed-loop poles | Files |
| --- | ---: | --- | --- |
| Single pendulum | 4 | −1, −2, −3, −4 | [MATLAB script](single/poleplacement.m) · [Simulink model](single/pandolvaroon1.slx) |
| Double pendulum | 6 | −1, −2, −3, −4, −5, −6 | [MATLAB script](double/poleplacement2.m) · [Simulink model](double/pandolvaroondouble2.slx) |

## Archived simulations

The scope traces show cart displacement and pendulum angles returning toward their equilibrium values in the cases recorded in the coursework reports.

![Archived single-pendulum closed-loop response](figures/single-response.png)

![Archived double-pendulum closed-loop response](figures/double-response.png)

## Run in MATLAB and Simulink

The models were saved with MATLAB/Simulink R2019b. MATLAB's Control System Toolbox is required for `place`. Start in the relevant project directory and run one case at a time because the models use case-specific variables from the MATLAB base workspace.

**Single pendulum** from the `single` directory:

```matlab
poleplacement
open_system('pandolvaroon1')
sim('pandolvaroon1');
```

**Double pendulum** from the `double` directory:

```matlab
poleplacement2
open_system('pandolvaroondouble2')
sim('pandolvaroondouble2');
```

Each script computes `k` and `closed_loop_poles`. The archived Simulink files use the corresponding fixed feedback gains. The scripts provide the parameter aliases referenced by the models. The linear pole calculations were independently checked during portfolio preparation. The Simulink results shown here are from the original coursework.

# Boeing 767-200 takeoff simulation

Academic coursework · 2020

I built a series of Simulink models for the takeoff ground roll and the initial airborne segment of a Boeing 767-200 course model. I modeled thrust and aerodynamic loads, integrated the equations of motion, and inspected speed, distance, and other outputs as the model progressed through rotation and liftoff.

| Stage | Model | Scope |
| --- | --- | --- |
| Baseline ground roll | [homework2.slx](models/homework2.slx) | Thrust, lift, drag, rolling resistance, speed, and distance |
| Runway and configuration effects | [homework3.slx](models/homework3.slx) | Headwind or tailwind, flap lift increment, runway slope, and rolling friction |
| Initial airborne segment | [homework4.slx](models/homework4.slx) | Airborne distance, altitude, and flight-path angle after the modeled liftoff condition |

## Archived outputs

![Baseline ground-roll speed versus time from the coursework](figures/ground-roll-speed.png)

![Altitude during the modeled airborne segment from the coursework](figures/airborne-altitude.png)

## Open and run

Open the models in Simulink. The files were saved with R2019b and use Simulink library blocks, including the Simulink Extras angle conversions. Run each model separately and inspect its Scope blocks. In the runway-effects model, the `ask from user` subsystem contains inputs for wind speed, rolling friction, and the lift increment from flaps. Some model inputs and outputs use U.S. customary units.

The simulations use simplified assignments and coursework assumptions. The figures come from the original reports.

# Boeing 747 six-degree-of-freedom flight dynamics

Academic coursework · 2020–2021

I implemented and analyzed a Boeing 747 model in Simulink. The model couples aerodynamic forces and moments with translational and rotational rigid-body equations. The coursework compares responses under baseline inputs and elevator and rudder deflections.

| Case | Input documented in the coursework | Model | Inspect |
| --- | --- | --- | --- |
| A | Zero aileron, elevator, and rudder deflections | [a.slx](models/a.slx) | Angle of attack, pitch attitude, pitch rate, and altitude |
| B | Elevator fixed at about 15° | [b.slx](models/b.slx) | Angle of attack, pitch attitude, and altitude |
| C | A rudder step with a final deflection of 20° | [c.slx](models/c.slx) | Sideslip, yaw and pitch attitudes, and altitude |

## Archived responses

The images show outputs recorded during the coursework. Their plotted time windows may differ from the settings in the saved models.

![Case A archived pitch-rate response](figures/baseline-pitch-rate.png)

![Case B archived pitch-attitude response](figures/elevator-pitch-attitude.png)

## Open and run

The models were saved with Simulink R2019b and reference the `sharedutil/Create 3x3 Matrix` library block. Open the desired file in Simulink, run the model, and inspect its Scope blocks.

In the archived Case C model, the rudder Step block has 20° in the **Initial value** field and leaves the **Final value** at the model default of 1 rad. The course report describes a step from 0 to 20°. To reproduce the reported command in a copy, set the initial value to `0` and the final value to `20*pi/180`. The alternative configuration has not been rerun.

## Project history

These files come from a later individual Simulation course submission. The Boeing 747 work began in a Flight Mechanics II team project.

A related flight-mechanics report analyzed longitudinal and lateral-directional stability with transfer functions and characteristic roots. The work compared the dynamic modes of the course model.

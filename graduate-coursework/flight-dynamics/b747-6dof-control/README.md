# Boeing 747-200 six-degree-of-freedom flight control

Advanced flight dynamics · Spring 2024

I modeled Boeing 747-200 flight dynamics and analyzed closed-loop responses for altitude, airspeed, and heading commands. The Simulink study coupled rigid-body dynamics and aerodynamic force and moment calculations with feedback control.

| Channel | Control design |
| --- | --- |
| Altitude | Altitude error commands pitch attitude, with pitch-rate and elevator feedback in the inner loops. |
| Airspeed | The speed-control loop commands throttle. |
| Heading | Heading error commands bank angle, with roll-rate and aileron feedback in the inner loops. |

The course report documents the subsystems and example response plots. The study uses Boeing 747-200 aerodynamic derivatives from Roskam's flight-dynamics reference.

## Simulink model

[SixDOF_B747_R2019b.slx](SixDOF_B747_R2019b.slx) contains the submitted course model. Its saved Simulink release is R2023a. The model includes Aerospace Blockset and shared library blocks. The trajectory below comes from the archived report.

![Archived three-dimensional trajectory from the Boeing 747-200 coursework simulation](figures/archived-trajectory.jpg)

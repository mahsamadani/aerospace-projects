# Boeing 747-200 handling qualities

Advanced flight dynamics · Spring 2024

I built a Boeing 747-200 geometry in OpenVSP and assessed its handling qualities at a selected cruise condition. The MATLAB calculation uses reference aerodynamic derivatives to estimate the short-period, phugoid, Dutch-roll, roll, and spiral modes. The report also examined changes in the airframe geometry and evaluated the resulting stability estimates using the coursework criteria.

| File | Purpose |
| --- | --- |
| [b747-200.vsp3](b747-200.vsp3) | Airframe geometry for OpenVSP and VSPAERO |
| [handling_qualities.m](handling_qualities.m) | Modal calculations exported from the MATLAB Live Script |

Open the geometry in OpenVSP. Run `handling_qualities` in MATLAB to reproduce the archived reference-derivative calculation. The script uses U.S. customary units. Its classification thresholds are those used in the coursework. The geometry is a coursework representation of the aircraft.

Reference for the baseline derivatives and handling-quality criteria: J. Roskam, *Airplane Flight Dynamics and Automatic Flight Controls*, Part I.

![Boeing 747-200 coursework geometry in OpenVSP](figures/b747-openvsp.jpg)

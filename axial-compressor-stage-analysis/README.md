# Axial compressor stage analysis

Academic coursework · 2021

MATLAB functions from a preliminary multistage axial-compressor design study. The functions compute velocity triangles, hub and tip geometry, and spanwise quantities including relative Mach number, diffusion factor, de Haller number, and solidity.

| Function | Purpose |
| --- | --- |
| [mid_stage.m](mid_stage.m) | Calculates a reference stage and rotor speed from supplied state and design inputs. |
| [other_stage.m](other_stage.m) | Evaluates another stage using supplied mean-radius geometry and rotor speed. |

The first line of each function defines the required MATLAB arguments. These are the archived stage functions. Reproducing the overall compressor design requires a separate stage-by-stage driver and input set.

# NLF(1)-0416 airfoil CFD

Academic coursework · 2021

I set up a two-dimensional steady airfoil study in ANSYS Workbench and Fluent, generated three structured C-grids, and compared surface pressure and force coefficients across the mesh sizes. My coursework report also compared the surface pressure coefficient with experimental reference data.

## Model

- Flow condition reported for this case: Mach 0.50 and nominal zero angle of attack.
- Solver: steady, pressure-based Fluent setup with the SST k–ω model.
- Boundaries: pressure far-field and stationary no-slip airfoil wall.
- Meshes: 40,284, 80,509, and 148,364 elements. The fine-mesh count comes from the mesh-quality table in the source report.

![Structured C-grid around the airfoil](figures/coarse-grid-near-airfoil.png)

![Mach contour from the coarse-grid run](figures/coarse-grid-mach.png)

## Grid comparison

| Mesh elements | Lift coefficient | Drag coefficient |
| ---: | ---: | ---: |
| 40,284 | 0.47175 | 0.011839 |
| 80,509 | 0.47013 | 0.011857 |
| 148,364 | 0.47108 | 0.011869 |

The coarse and medium grids gave closely matching pressure distributions in the archived comparison. The table shows the computed force coefficients for this one case. The archived runs do not establish formal grid convergence or quantify discretization uncertainty.

![Surface pressure coefficients for the three CFD mesh sizes](figures/surface-pressure.png)

## Files

- [Grid summary CSV](data/grid-summary.csv) transcribes the mesh and force-coefficient tables from the report.
- [Surface pressure CSV](data/surface-pressure.csv) contains the three CFD series from the archived export. The first coordinate is the chordwise coordinate on the export's approximately 0–1 scale. Small excursions at the leading edge and duplicate coordinates are retained as exported.
- [Plotting script](plot_surface_pressure.py) regenerates the pressure plot with Python 3 and Matplotlib. The computed series are shown as points because the export does not identify upper and lower surfaces as separate columns.
- The mesh and Mach images are from the original coursework report. The full Fluent project and external reference measurements are held with the source coursework.

From this directory, run `python plot_surface_pressure.py` to recreate the plot.

**Reference for the benchmark geometry and experimental comparison:** AGARD Advisory Report 303, Volume I, *A Selection of Experimental Test Cases for the Validation of CFD Codes*.

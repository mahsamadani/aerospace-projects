# Multi-agent consensus

Cooperative control · Spring 2024

In the first assignment, I constructed three five-agent communication graphs: connected undirected, strongly connected directed, and directed with a spanning tree. I compared the Laplacian spectra and consensus values, and studied how balancing the directed graph affected agreement.

The second assignment examined graph connectivity and convergence, adaptive edge weights, and higher-order integrator dynamics. The exercises use abstract agent states and generic communication graphs.

- [graph_spectra.m](graph_spectra.m) reproduces the first assignment's matrix and eigenvalue calculations. The balancing example uses a fixed eigenvector index from the archived script. Eigenvalue order can vary between MATLAB versions.
- The second assignment is summarized here. Its original Simulink workshop blocks were documented in the report.

PRECODE Mine-by Hydro-Mechanical Model


This repository contains a coupled hydro-mechanical numerical model of the PRECODE mine-by experiment conducted at the BedrettoLab, Switzerland.
The model was developed using the MOOSE Framework, while the computational mesh was generated using Gmsh.


The repository includes the following files:

•	PRECODE.i – Main MOOSE input file defining the numerical model, including its physical parameters, initial and boundary conditions, and simulation settings.
•	precode-opt – MOOSE optimization/options file containing additional configuration settings.
•	PRECODE_mesh.msh – Computational mesh generated using Gmsh.
•	PRECODE.e – ExodusII output file containing the computational mesh and numerical results of the hydro-mechanical simulations, suitable for visualisation and post-processing in ParaView.


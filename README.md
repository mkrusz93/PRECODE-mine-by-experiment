# PRECODE Mine-by Hydro-Mechanical Model

This repository contains a coupled hydro-mechanical numerical model of the PRECODE mine-by experiment conducted at the BedrettoLab, Switzerland.

The numerical model was developed using the [MOOSE Framework](https://mooseframework.inl.gov/), and the computational mesh was generated using [Gmsh](https://gmsh.info/).

## Repository Contents

The repository includes the following files:

- **`PRECODE.i`** – Main MOOSE input file defining the numerical model, including its physical parameters, initial and boundary conditions, and simulation settings.
- **`precode-opt`** – MOOSE optimization/options file containing additional configuration settings for running the model.
- **`PRECODE_mesh.msh`** – Computational mesh generated using Gmsh.
- **`PRECODE.geo`** – Gmsh geometry and mesh-generation script used to define the computational domain and generate the mesh.

## Simulation Output

The simulation generates ExodusII output files (`.e`), which contain the computational mesh and numerical results, including the spatial distribution of model variables over the simulation time steps. These files can be opened and post-processed using scientific visualization software such as [ParaView](https://www.paraview.org/).

Large simulation output files are not included in this repository.


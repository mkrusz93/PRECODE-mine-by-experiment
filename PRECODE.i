#This is a coupled hydro-mechanical model of the PRECODE mine-by experiment in the BedrettoLab, Switzerland. The model was created in the MOOSE Framework and mesh was created using Gmsh software.  

active_block_names = 'bedretto_volume rock_volume precode_step1_volume precode_step2_volume precode_step3_volume precode_step4_volume precode_step5_volume precode_step6_volume precode_step7_volume precode_step8_volume precode_step9_volume'
inactive_block_names = 'tunnel_inactive'

[GlobalParams]
  time_unit = days
  displacements = 'disp_x disp_y disp_z'
  PorousFlowDictator = dictator
  biot_coefficient = 0.17
[]

[Problem]
  kernel_coverage_check = 'SKIP_LIST'
  kernel_coverage_block_list = 'tunnel_inactive'
  material_coverage_check = 'SKIP_LIST'
  material_coverage_block_list = 'tunnel_inactive'
[]

[Mesh]
 

  [file]
    type = FileMeshGenerator
    #file = PRECODE_3D_Michal_22052025.msh #for publication finest mesh
    #file = PRECODE_3D_Michal_31032025.msh #for benchmarking
    #file = PRECODE_3D_Michal_21092026.msh #for benchmarking vol2
    #file = PRECODE_3D_Michal_29092026.msh #finer mesh
    file = bedretto_precode_rotated.msh #finer mesh
    #file = PRECODE_3D_Michal_23102024.msh #coarse model but used for most of runs
    #file = PRECODE_3D_Michal_16032025.msh #(fine mesh based on PRECODE_3D_Michal_18102024.geo but has to be still finer)
  []


  [interval3]
    input = file
    type = ExtraNodesetGenerator
    new_boundary = interval3
    coord = '-9.807 17.168 2.127'
    use_closest_node = true
  []

  [interval2]
    input = interval3
    type = ExtraNodesetGenerator
    new_boundary = interval2
    coord = '-11.107 14.783 1.870'
    use_closest_node = true
  []

  [interval1]
    input = interval2
    type = ExtraNodesetGenerator
    new_boundary = interval1
    coord = '-12.386 12.443 1.617'
    use_closest_node = true
  []

  add_subdomain_names = '${inactive_block_names}'
  #second_order = true
[]



[Variables]
  [disp_x]
    block = '${active_block_names}'
    #order = SECOND
  []
  [disp_y]
    block = '${active_block_names}'
    #order = SECOND
  []
  [disp_z]
    block = '${active_block_names}'
    #order = SECOND
  []
  [porepressure]
    #scaling = 1e-5
    block = '${active_block_names}'
    #order = SECOND
  []
[]

[Physics]
  [SolidMechanics]
    [QuasiStatic]
      [all]
        strain = SMALL
        incremental = true
        eigenstrain_names = ini_stress
        block = '${active_block_names}'
      []
    []
  []
[]

[ICs]
  [porepressure]
    type = FunctionIC
    variable = porepressure
    function = '1.95'
    block = '${active_block_names}'
  []

  [./perm_rock]
    type = FunctionIC
    variable = perm_rock
   function = '5e-19'  # do 5e-19
  [../]
[]

[Kernels]

  [poro_x]
    type = PorousFlowEffectiveStressCoupling
    use_displaced_mesh = false
    variable = disp_x
    component = 0
    block = '${active_block_names}'
  []
  [poro_y]
    type = PorousFlowEffectiveStressCoupling
    use_displaced_mesh = false
    variable = disp_y
    component = 1
    block = '${active_block_names}'
  []
  [poro_z]
    type = PorousFlowEffectiveStressCoupling
    use_displaced_mesh = false
    variable = disp_z
    component = 2
    block = '${active_block_names}'
  []
  [mass0]
    type = PorousFlowMassTimeDerivative
    fluid_component = 0
    variable = porepressure
    block = '${active_block_names}'
  []
  [flux]
    type = PorousFlowAdvectiveFlux
    #type = PorousFlowFullySaturatedDarcyFlow
    use_displaced_mesh = false
    variable = porepressure
    gravity = '0 0 0'
    fluid_component = 0
    block = '${active_block_names}'
    #full_upwind_threshold = 0
  []
  [poro_vol_exp]
    type = PorousFlowMassVolumetricExpansion
    variable = porepressure
    fluid_component = 0
    block = '${active_block_names}'
  []
[]

[AuxVariables]

  [volumetric_strain]
    order = CONSTANT
    family = MONOMIAL
  []
  [maxprincipal]
    order = CONSTANT
    family = MONOMIAL
  []
  [midprincipal]
    order = CONSTANT
    family = MONOMIAL
  []
  [minprincipal]
    order = CONSTANT
    family = MONOMIAL
  []
  [stress_xx]
    order = CONSTANT
    family = MONOMIAL
  []
  [stress_xy]
    order = CONSTANT
    family = MONOMIAL
  []
  [stress_xz]
    order = CONSTANT
    family = MONOMIAL
  []
  [stress_yx]
    order = CONSTANT
    family = MONOMIAL
  []
  [stress_yy]
    order = CONSTANT
    family = MONOMIAL
  []
  [stress_yz]
    order = CONSTANT
    family = MONOMIAL
  []
  [stress_zx]
    order = CONSTANT
    family = MONOMIAL
  []
  [stress_zy]
    order = CONSTANT
    family = MONOMIAL
  []
  [stress_zz]
    order = CONSTANT
    family = MONOMIAL
  []
  [total_strain_xx]
    order = CONSTANT
    family = MONOMIAL
  []
  [total_strain_xy]
    order = CONSTANT
    family = MONOMIAL
  []
  [total_strain_xz]
    order = CONSTANT
    family = MONOMIAL
  []
  [total_strain_yx]
    order = CONSTANT
    family = MONOMIAL
  []
  [total_strain_yy]
    order = CONSTANT
    family = MONOMIAL
  []
  [total_strain_yz]
    order = CONSTANT
    family = MONOMIAL
  []
  [total_strain_zx]
    order = CONSTANT
    family = MONOMIAL
  []
  [total_strain_zy]
    order = CONSTANT
    family = MONOMIAL
  []
  [total_strain_zz]
    order = CONSTANT
    family = MONOMIAL
  []

  #[perm_bed]
  #  order = CONSTANT
  #  family = MONOMIAL
  #[]

  [./damage]
    family = MONOMIAL
    order = CONSTANT
  []

  [./perm_rock]
    family = MONOMIAL
    order = CONSTANT
  []

  [./nx]
    family = MONOMIAL
    order = CONSTANT
  []

  [./ny]
    family = MONOMIAL
    order = CONSTANT
  []

  [./nz]
    family = MONOMIAL
    order = CONSTANT
  []

  [./dip_angle]
    family = MONOMIAL
    order = CONSTANT
  []

  [./dip_direction]
    family = MONOMIAL
    order = CONSTANT
  []

[]

[AuxKernels]


   [volumetric_strain]
    type = RankTwoScalarAux
    variable = volumetric_strain
    rank_two_tensor = total_strain
    scalar_type = VolumetricStrain
    block = '${active_block_names}'
  []

  [maxprincipal]
    type = RankTwoScalarAux
    rank_two_tensor = stress
    variable = maxprincipal
    scalar_type = MaxPRiNCIpAl
    block = '${active_block_names}'
  []
  [midprincipal]
    type = RankTwoScalarAux
    rank_two_tensor = stress
    variable = midprincipal
    scalar_type = MidPRiNCIpAl
    block = '${active_block_names}'
  []
  [minprincipal]
    type = RankTwoScalarAux
    rank_two_tensor = stress
    variable = minprincipal
    scalar_type = MiNPRiNCIpAl
    block = '${active_block_names}'
  []
  [stress_xx]
    type = RankTwoAux
    rank_two_tensor = stress
    variable = stress_xx
    index_i = 0
    index_j = 0
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [stress_xy]
    type = RankTwoAux
    rank_two_tensor = stress
    variable = stress_xy
    index_i = 0
    index_j = 1
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [stress_xz]
    type = RankTwoAux
    rank_two_tensor = stress
    variable = stress_xz
    index_i = 0
    index_j = 2
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [stress_yx]
    type = RankTwoAux
    rank_two_tensor = stress
    variable = stress_yx
    index_i = 1
    index_j = 0
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [stress_yy]
    type = RankTwoAux
    rank_two_tensor = stress
    variable = stress_yy
    index_i = 1
    index_j = 1
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [stress_yz]
    type = RankTwoAux
    rank_two_tensor = stress
    variable = stress_yz
    index_i = 1
    index_j = 2
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [stress_zx]
    type = RankTwoAux
    rank_two_tensor = stress
    variable = stress_zx
    index_i = 2
    index_j = 0
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [stress_zy]
    type = RankTwoAux
    rank_two_tensor = stress
    variable = stress_zy
    index_i = 2
    index_j = 1
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [stress_zz]
    type = RankTwoAux
    rank_two_tensor = stress
    variable = stress_zz
    index_i = 2
    index_j = 2
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [total_strain_xx]
    type = RankTwoAux
    rank_two_tensor = total_strain
    variable = total_strain_xx
    index_i = 0
    index_j = 0
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [total_strain_xy]
    type = RankTwoAux
    rank_two_tensor = total_strain
    variable = total_strain_xy
    index_i = 0
    index_j = 1
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [total_strain_xz]
    type = RankTwoAux
    rank_two_tensor = total_strain
    variable = total_strain_xz
    index_i = 0
    index_j = 2
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [total_strain_yx]
    type = RankTwoAux
    rank_two_tensor = total_strain
    variable = total_strain_yx
    index_i = 1
    index_j = 0
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [total_strain_yy]
    type = RankTwoAux
    rank_two_tensor = total_strain
    variable = total_strain_yy
    index_i = 1
    index_j = 1
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [total_strain_yz]
    type = RankTwoAux
    rank_two_tensor = total_strain
    variable = total_strain_yz
    index_i = 1
    index_j = 2
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [total_strain_zx]
    type = RankTwoAux
    rank_two_tensor = total_strain
    variable = total_strain_zx
    index_i = 2
    index_j = 0
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [total_strain_zy]
    type = RankTwoAux
    rank_two_tensor = total_strain
    variable = total_strain_zy
    index_i = 2
    index_j = 1
    execute_on = timestep_end
    block = '${active_block_names}'
  []
  [total_strain_zz]
    type = RankTwoAux
    rank_two_tensor = total_strain
    variable = total_strain_zz
    index_i = 2
    index_j = 2
    execute_on = timestep_end
    block = '${active_block_names}'
  []

[]

[BCs]
  [no_x]
    type = DirichletBC
    variable = disp_x
    boundary = 'x_rock_west x_rock_east y_rock_north y_rock_south z_rock_bottom z_rock_top'
    value = 0
  []
  [no_y]
    type = DirichletBC
    variable = disp_y
    boundary = 'x_rock_west x_rock_east y_rock_north y_rock_south z_rock_bottom z_rock_top'
    value = 0
  []
  [no_z]
    type = DirichletBC
    variable = disp_z
    boundary = 'x_rock_west x_rock_east y_rock_north y_rock_south z_rock_bottom z_rock_top'
    value = 0
  []

  [ring_pressure_bedretto]
    type = PorousFlowPiecewiseLinearSink
    variable = porepressure
    PT_shift = 0.1
    pt_vals = '-1E3 1E3'
    multipliers = '-1 1'
    fluid_phase = 0
    flux_function = ringPressure_bedretto
    boundary = 'bedretto y_bedretto_furka y_bedretto_entrance'
  []

  [ring_pressure_precode_1]
    type = PorousFlowPiecewiseLinearSink
    variable = porepressure
    PT_shift = 0.1
    pt_vals = '-1E3 1E3'
    multipliers = '-1 1'
    fluid_phase = 0
    flux_function = ringPressure_precode_1
    boundary = 'precode_step1'
  []

  [ring_pressure_precode_2]
    type = PorousFlowPiecewiseLinearSink
    variable = porepressure
    PT_shift = 0.1
    pt_vals = '-1E3 1E3'
    multipliers = '-1 1'
    fluid_phase = 0
    flux_function = ringPressure_precode_2
    boundary = 'precode_step2'
  []

  [ring_pressure_precode_3]
    type = PorousFlowPiecewiseLinearSink
    variable = porepressure
    PT_shift = 0.1
    pt_vals = '-1E3 1E3'
    multipliers = '-1 1'
    fluid_phase = 0
    flux_function = ringPressure_precode_3
    boundary = 'precode_step3'
  []

  [ring_pressure_precode_4]
    type = PorousFlowPiecewiseLinearSink
    variable = porepressure
    PT_shift = 0.1
    pt_vals = '-1E3 1E3'
    multipliers = '-1 1'
    fluid_phase = 0
    flux_function = ringPressure_precode_4
    boundary = 'precode_step4'
  []

  [ring_pressure_precode_5]
    type = PorousFlowPiecewiseLinearSink
    variable = porepressure
    PT_shift = 0.1
    pt_vals = '-1E3 1E3'
    multipliers = '-1 1'
    fluid_phase = 0
    flux_function = ringPressure_precode_5
    boundary = 'precode_step5'
  []

  [ring_pressure_precode_6]
    type = PorousFlowPiecewiseLinearSink
    variable = porepressure
    PT_shift = 0.1
    pt_vals = '-1E3 1E3'
    multipliers = '-1 1'
    fluid_phase = 0
    flux_function = ringPressure_precode_6
    boundary = 'precode_step6'
  []

  [ring_pressure_precode_7]
    type = PorousFlowPiecewiseLinearSink
    variable = porepressure
    PT_shift = 0.1
    pt_vals = '-1E3 1E3'
    multipliers = '-1 1'
    fluid_phase = 0
    flux_function = ringPressure_precode_7
    boundary = 'precode_step7'
  []

  [ring_pressure_precode_8]
    type = PorousFlowPiecewiseLinearSink
    variable = porepressure
    PT_shift = 0.1
    pt_vals = '-1E3 1E3'
    multipliers = '-1 1'
    fluid_phase = 0
    flux_function = ringPressure_precode_8
    boundary = 'precode_step8'
  []

  [ring_pressure_precode_9]
    type = PorousFlowPiecewiseLinearSink
    variable = porepressure
    PT_shift = 0.1
    pt_vals = '-1E3 1E3'
    multipliers = '-1 1'
    fluid_phase = 0
    flux_function = ringPressure_precode_9
    boundary = 'precode_step9'
  []
  

  [base]
    type = PorousFlowPiecewiseLinearSink
    variable = porepressure
    PT_shift = 1.95
    pt_vals = '-1E3 1E3'
    multipliers = '-1 1'
    fluid_phase = 0
    flux_function = 1e3
    boundary = 'x_rock_west x_rock_east y_rock_north y_rock_south z_rock_bottom z_rock_top'
  []

[]

[Functions]
  [ringPressure_bedretto]
   type = ParsedFunction
   expression = 'if(t<150,0, 1e3)'
   []

  [ringPressure_precode_1]
    type = ParsedFunction
    expression = 'if(t<575,0, 1e3)'
  []

  [ringPressure_precode_2]
    type = ParsedFunction
    expression = 'if(t<582.7,0, 1e3)'
  []

  [ringPressure_precode_3]
    type = ParsedFunction
    expression = 'if(t<584.5,0, 1e3)'
  []

  [ringPressure_precode_4]
    type = ParsedFunction
    expression = 'if(t<588.6,0, 1e3)'
  []

  [ringPressure_precode_5]
    type = ParsedFunction
    expression = 'if(t<590.4,0, 1e3)'
  []

  [ringPressure_precode_6]
    type = ParsedFunction
    expression = 'if(t<591.5,0, 1e3)'
  []

  [ringPressure_precode_7]
    type = ParsedFunction
    expression = 'if(t<598.4,0, 1e3)'
  []

  [ringPressure_precode_8]
    type = ParsedFunction
    expression = 'if(t<601.3,0, 1e3)'
  []

  [ringPressure_precode_9]
    type = ParsedFunction
    expression = 'if(t<604.2,0, 1e3)'
  []

[]

[MeshModifiers]
  [GlobalSubdomainModifier]
    type = TimedSubdomainModifier
    times = '150 575.0 582.7 584.5 588.6 590.4 591.5 598.4 601.3 604.2'
    blocks_from = 'bedretto_volume precode_step1_volume precode_step2_volume precode_step3_volume precode_step4_volume precode_step5_volume precode_step6_volume precode_step7_volume precode_step8_volume precode_step9_volume'
    blocks_to = 'tunnel_inactive tunnel_inactive tunnel_inactive tunnel_inactive tunnel_inactive tunnel_inactive tunnel_inactive tunnel_inactive tunnel_inactive tunnel_inactive'
    execute_on = 'INITIAL TIMESTEP_END' #changed from Timestep_begin
  []
[]

[UserObjects]
  [dictator]
    type = PorousFlowDictator
    porous_flow_vars = 'porepressure disp_x disp_y disp_z'
    number_fluid_phases = 1
    number_fluid_components = 1
  []
[]

[Modules]
  [FluidProperties]
    [simple_fluid]
      type = SimpleFluidProperties
      bulk_modulus = 2.2e3 #MPa
      density0 = 1000
      thermal_expansion = 0
      viscosity = 9.0e-10 #probably in MPa*s
    []
  []
[]

[Materials]
  [temperature]
    type = PorousFlowTemperature
    block = '${active_block_names}'
  []
  [eff_fluid_pressure]
    type = PorousFlowEffectiveFluidPressure
    block = '${active_block_names}'
  []
  [vol_strain]
    type = PorousFlowVolumetricStrain
    block = '${active_block_names}'
  []
  [ppss]
    type = PorousFlow1PhaseFullySaturated
    porepressure = porepressure
    block = '${active_block_names}'
  []
  [massfrac]
    type = PorousFlowMassFraction
    block = '${active_block_names}'
  []
  [simple_fluid]
    type = PorousFlowSingleComponentFluid
    fp = simple_fluid
    phase = 0
    block = '${active_block_names}'
  []
  [porosity_bulk]
    type = PorousFlowPorosity
    fluid = true
    mechanical = true
    ensure_positive = true
    porosity_zero = 0.00348
    solid_bulk = 46.67e3
    block = '${active_block_names}'
  []

  [permeability_bulk]
    #type = PorousFlowPermeabilityConst
    type = PorousFlowPermeabilityConstFromVar
    perm_xx = perm_rock
    perm_yy = perm_rock
    perm_zz = perm_rock
    block = 'bedretto_volume rock_volume precode_step1_volume precode_step2_volume precode_step3_volume precode_step4_volume precode_step5_volume precode_step6_volume precode_step7_volume precode_step8_volume precode_step9_volume'
  []


  [relperm0]
    type = PorousFlowRelativePermeabilityCorey
    n = 0
    phase = 0
    block = '${active_block_names}'
  []
  [elasticity]
    type = ComputeIsotropicElasticityTensor
    poissons_ratio = 0.25
    youngs_modulus = 70e3
    block = 'bedretto_volume rock_volume precode_step1_volume precode_step2_volume precode_step3_volume precode_step4_volume precode_step5_volume precode_step6_volume precode_step7_volume precode_step8_volume precode_step9_volume'
  []


  [ini_stress]
    type = ComputeEigenstrainFromInitialStress
    initial_stress = '-17.0607 -3.86 0.0 -3.86 -26.2607 0.0 0.0 0.0 -30.4607'
    eigenstrain_name = ini_stress
    block = '${active_block_names}'
  
  []

  [stress_0]
    type = ComputeMultipleInelasticStress
    block = '${active_block_names}'
    inelastic_models = ''
    perform_finite_strain_rotations = false
    tangent_operator = 'nonlinear'
  []

  [undrained_density_0]
    type = GenericConstantMaterial
    prop_names = density
    prop_values = 2650
    block = '${active_block_names}'
    #based on Ma et al., 2022
  []
[]

[Preconditioning]

  [.\SMP]

    type = SMP

    full = true

    petsc_options = '-ksp_snes_ew'

    petsc_options_iname = '-ksp_type -pc_type -pc_hypre_type -sub_pc_type -sub_pc_factor_shift_type -sub_pc_factor_levels -ksp_gmres_restart'

    petsc_options_value = 'gmres hypre boomeramg lu NONZERO 4 301'
  []
[]



[Executioner]
  type = Transient

  solve_type = 'PJFNK'
  automatic_scaling = true
  compute_scaling_once = false
  #scaling_group_variables = 'porepressure'
  #resid_vs_jac_scaling_param = 1.0
  line_search = none

  nl_abs_tol = 1e-9 #shoule be -5 or -7
  nl_rel_tol = 1e-8

  #nonlinear residuals printed (1st); the absolute tollerance that i get should be smaller than the first nonlinear residual 8around 2 or 3 smaller than then nonlinear residual)

  nl_max_its = 15
  l_max_its = 10

  [TimeStepper]
    type = FunctionDT
    function = 'if(t<150, 30,if(t<575,25, 0.1))'
    #function = 'if(t<150, 30,if(t<575,25, 0.2))'
  []
  start_time = -30
  end_time = 606
[]

[Outputs]
  exodus = true
  csv = true
  print_linear_residuals = false
  checkpoint = false
[]

[Debug]
  show_var_residual_norms = true
 
[]

[Postprocessors]
  #############################################################################
  #PWP borehole
  [PWP_int3_Pp]
    type = PointValue
    point = '-9.807 17.168 2.127'
    #point = '-9.861 17.069 2.116' #bottom depth (closer to borehole end) of the interval is assumed
    variable = porepressure
  []

  [PWP_int2_Pp]
    type = PointValue
    point = '-11.107 14.783 1.870'
    #point = '-11.160 14.690 1.859' #bottom depth (closer to borehole end) of the interval is assumed
    variable = porepressure
  []

  [PWP_int1_Pp]
    type = PointValue
    point = '-12.386 12.443 1.617'
    #point = '-12.453 12.307 1.604' #this is the end point of the PWP borehole
    variable = porepressure
  []

  [PWP_int3_vol_strain]
    type = PointValue
    point = '-9.807 17.168 2.127'
    variable = volumetric_strain
  []

  [PWP_int2_vol_strain]
    type = PointValue
    point = '-11.107 14.783 1.870'  
    variable = volumetric_strain
  []

  [PWP_int1_vol_strain]
    type = PointValue
    point = '-12.386 12.443 1.617'
    variable = volumetric_strain
  []

  [PWP_int3_S1]
    type = PointValue
    point = '-9.807 17.168 2.127'
    #point = '-9.861 17.069 2.116' #bottom depth (closer to borehole end) of the interval is assumed
    variable = minprincipal
  []

  [PWP_int2_S1]
    type = PointValue
    point = '-11.107 14.783 1.870'
    #point = '-11.160 14.690 1.859' #bottom depth (closer to borehole end) of the interval is assumed
    variable = minprincipal
  []

  [PWP_int1_S1]
    type = PointValue
    point = '-12.386 12.443 1.617'
    #point = '-12.453 12.307 1.604' #this is the end point of the PWP borehole
    variable = minprincipal
  []

    [PWP_int3_S2]
    type = PointValue
    point = '-9.807 17.168 2.127'
    #point = '-9.861 17.069 2.116' #bottom depth (closer to borehole end) of the interval is assumed
    variable = midprincipal
  []

  [PWP_int2_S2]
    type = PointValue
    point = '-11.107 14.783 1.870'
    #point = '-11.160 14.690 1.859' #bottom depth (closer to borehole end) of the interval is assumed
    variable = midprincipal
  []

  [PWP_int1_S2]
    type = PointValue
    point = '-12.386 12.443 1.617'
    #point = '-12.453 12.307 1.604' #this is the end point of the PWP borehole
    variable = midprincipal
  []

    [PWP_int3_S3]
    type = PointValue
    point = '-9.807 17.168 2.127'
    #point = '-9.861 17.069 2.116' #bottom depth (closer to borehole end) of the interval is assumed
    variable = maxprincipal
  []

  [PWP_int2_S3]
    type = PointValue
    point = '-11.107 14.783 1.870'
    #point = '-11.160 14.690 1.859' #bottom depth (closer to borehole end) of the interval is assumed
    variable = maxprincipal
  []

  [PWP_int1_S3]
    type = PointValue
    point = '-12.386 12.443 1.617'
    #point = '-12.453 12.307 1.604' #this is the end point of the PWP borehole
    variable = maxprincipal
  []


[]

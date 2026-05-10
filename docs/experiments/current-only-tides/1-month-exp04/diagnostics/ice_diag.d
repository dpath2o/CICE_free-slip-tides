 --------------------------------
    (input_data)
   CICE model diagnostic output  
 --------------------------------
  
 (input_data)NOTE: runtype=continue, setting restart=.true.
  
  Overview of model configuration with relevant parameters
 =========================================================
 For details, compare namelist output below with the
 Case Settings section in the model documentation.
  
  Calendar
 --------------------------------
 days_per_year    =            365  : number of days in a model year
 use_leap_years   =              T  : leap days are included
 dt               =        1800.00  : model time step
  
  Grid, Discretization
 --------------------------------
 grid_format      =         pop_nc
 grid_type        =        tripole  : grid file with northern hemisphere zipper
 grid_ice         =              C
   grid_ice_thrm  =              T
   grid_ice_dynu  =              E
   grid_ice_dynv  =              N
 grid_atm         =              A
   grid_atm_thrm  =              T
   grid_atm_dynu  =              T
   grid_atm_dynv  =              T
 grid_ocn         =              A
   grid_ocn_thrm  =              T
   grid_ocn_dynu  =              T
   grid_ocn_dynv  =              T
 kmt_type         =           file
 use_bathymetry   =              T  : bathymetric input data is used
 bathymetry_format=        default
 nilyr            =              4  : number of ice layers (equal thickness)
 nslyr            =              1  : number of snow layers (equal thickness)
 nblyr            =              1  : number of bio layers (equal thickness)
 dEdd interior and sfc scattering layers are used in both ice, snow (unequal)
 ncat             =              5  : number of ice categories
 kcatbound        =              0  : original ITD category bounds
 kitd             =              1  : linear remapping ITD approx
 tr_fsd           =              F  : floe size distribution is disabled
 nfsd             =              1  : number of floe size categories
  
  Horizontal Dynamics
 --------------------------------
 kdyn             =              1  : elastic-viscous-plastic dynamics
 dyn_area_min     =     0.1000E-02  : min ice area concentration to activate dynamics
 dyn_mass_min     =     0.1000E-01  : min ice mass to activate dynamics (kg/m2)
 boundary_condition      free_slip  : horizontal boundary condition
        form_func =   blend_strain
 revised_evp      =              F  : revised EVP formulation not used
 evp_algorithm    =  standard_2d : standard 2d EVP solver
 ndtd             =              1  : number of dynamics/advection/ridging/steps per thermo timestep
 ndte             =            720  : number of EVP or EAP subcycles
 yield_curve      =        ellipse  : yield curve
 e_yieldcurve     =           1.20  : aspect ratio of yield curve
 e_plasticpot     =           1.20  : aspect ratio of plastic potential
     deltamin     =     0.1000E-10  : minimum delta for viscosities
     capping_meth =            sum  : capping method for viscosities
     elasticDamp  =           0.09  : coefficient for calculating the parameter E
 coriolis         =       latitude  : latitude-dependent Coriolis parameter
 ssh_stress       =    geostrophic  : from ocean velocity
 advection        =          remap  : linear remapping advection
 seabed_stress    =              F  : no seabed stress parameterization
       visc_method=       avg_zeta  : viscosities method (U point)
 Ktens            =           0.20  : tensile strength factor
  
  Mechanical Deformation (Ridging) and Ice Strength
 --------------------------------------------------
 tr_lvl           =              F  : ridging related tracers
 kridge           =              1  : ridging enabled
 krdg_partic      =              1  : new participation function
 mu_rdg           =           3.00  : e-folding scale of ridged ice
 krdg_redist      =              1  : new redistribution function
 kstrength        =              0  : Hibler (1979)
 Pstar            =   0.275000D+05  : P* strength factor
 Cstar            =          20.00  : C* strength exponent factor
  
  Thermodynamics
 --------------------------------
 ktherm           =              2  : mushy-layer thermo
 dt               =        1800.00  : thermodynamic time step
 ksno             =           0.30  : snow thermal conductivity
 a_rapid_mode     =           0.00  : brine channel diameter
 Rac_rapid_mode   =          10.00  : critical Rayleigh number
 aspect_rapid_mode=           1.00  : brine convection aspect ratio
 dSdt_slow_mode   =  -0.500000D-07  : drainage strength parameter
 phi_c_slow_mode  =           0.05  : critical liquid fraction
 phi_i_mushy      =           0.85  : solid fraction at lower boundary
 Tliquidus_max    =          -0.10  : max mush liquidus temperature
 hfrazilmin       =           0.05  : minimum new frazil ice thickness
  
  Radiation
 --------------------------------
 shortwave        =           dEdd  : delta-Eddington multiple-scattering method
 R_ice            =           0.00  : tuning parameter for sea ice albedo
 R_pnd            =           0.00  : tuning parameter for ponded sea ice albedo
 R_snw            =           1.50  : tuning parameter for snow broadband albedo
 dT_mlt           =           1.50  : change in temperature per change in snow grain radius
 rsnw_mlt         =        1500.00  : maximum melting snow grain radius
 kalg             =           0.60  : absorption coefficient for algae
 emissivity       =       0.985000  : emissivity of snow and ice
 sw_redist        =              F  : redistribute internal shortwave to surface
  
  Atmospheric Forcing / Coupling
 --------------------------------
 calc_Tsfc        =              T  : calculate surface temperature as part of thermo
 calc_strair      =              T  : calculate wind stress and speed
 rotate_wind      =              T  : rotate wind/stress to computational grid
 formdrag         =              F  : use form drag parameterization
 iceruf           =       0.000500  : ice surface roughness at atmosphere interface (m)
 semi_implicit_Tsfc              F  : surface temperature coupling option based on d(hf)/dTs
 vapor_flux_correcti             F  : mass/enthalpy correction for evaporation/sublimation
 highfreq         =              F  : high-frequency atmospheric coupling
 natmiter         =              5  : number of atmo boundary layer iterations
 atmiter_conv     =           0.00  : convergence criterion for ustar
 atmbndy          =     similarity  : stability-based boundary layer
  
  Oceanic Forcing / Coupling
 --------------------------------
 oceanmixed_ice   =              T  : ocean mixed layer calculation (SST) enabled
      WARNING: ocean mixed layer ON
      WARNING: will impact ocean forcing interaction
      WARNING: coupled forcing will be modified by mixed layer routine
           hmix_0 =          60.00
 saltflux_option  =       constant
 ice_ref_salinity =           4.00
 tfrz_option      =          mushy  : Assur (1958) as in mushy-layer thermo (ktherm=2)
 congel_freeze    =       two-step
 update_ocn_f     =              F  : frazil water/salt fluxes not included in ocean fluxes
 cpl_frazil       = fresh_ice_corr
 l_mpond_fresh    =              F  : pond water not retained on ice (virtual only)
 fbot_xfer_type   =       constant  : ocean heat transfer coefficient is constant
 ustar_min        =       0.000500  : minimum value of ocean friction velocity
 hi_min           =       0.010000  : minimum ice thickness allowed (m)
    calc_dragio   =              T  : dragio computed from iceruf_ocn
 iceruf_ocn       =           0.03  : under-ice roughness length
  
  Age related tracers
 --------------------------------
 tr_iage          =              F  : chronological ice age
 tr_FY            =              F  : first-year ice area
  
  Melt ponds
 --------------------------------
 Using default dEdd melt pond scheme for testing only
 hs0              =           0.00  : snow depth of transition to bare sea ice
 rfracmin         =           0.15  : minimum fraction of melt water added to ponds
 rfracmax         =           1.00  : maximum fraction of melt water added to ponds
  
  Snow redistribution/metamorphism tracers
 -----------------------------------------
  
  Primary state variables, tracers
    (excluding biogeochemistry)
 ---------------------------------
 Conserved properties (all tracers are conserved):
 ice concentration, volume and enthalpy
 snow volume and enthalpy
        ice salinity
 Non-conserved properties:
 ice surface temperature
 ice velocity components and internal stress
  
  Other ice_in namelist parameters:
 ===================================== 
 version_name     =  CICE_6.6.2
 runtype          =  continue
 year_init        =    1993
 month_init       =       1
 day_init         =       1
 sec_init         =       0
 istep0           =       0
 npt_unit         =  m
 npt              =       1
 diagfreq         =      24
 print_global     =       F
 print_points     =       F
 debug_model      =       F
 debug_model_step =             1
 debug_model_i    =      -1
 debug_model_i    =      -1
 debug_model_iblk =      -1
 debug_model_task =      -1
 timer_stats      =       F
 memory_stats     =       F
 bfbflag          =  off
 numin            =      21
 numax            =      89
 grid_outfile     =       F
 histfreq         =      h     x     x     x     x 
 histfreq_n       =       1     1     1     1     1
 histfreq_base    =  zero  zero  zero  zero  zero  
 hist_avg         =    F  T  T  T  T
 hist_suffix      =  x     x     x     x     x     
 history_dir      =  ./history/
 history_file     =  iceh
 history_precision=       4
 history_format   =  cdf1
 history_rearranger  default
 history_iotasks  =     -99
 history_root     =     -99
 history_stride   =     -99
 hist_time_axis   =  end
 history_deflate  =       0
 history_chunksize=       0     0
 dumpfreq         =      m     x     x     x     x 
 dumpfreq_n       =       1     1     1     1     1
 dumpfreq_base    =  init  init  init  init  init  
 dump_last        =       F
 restart          =       T
 restart_dir      =  ./restart/
 restart_ext      =       F
 restart_coszen   =       F
 restart_format   =  cdf1
 restart_deflate  =       0
 restart_chunksize=       0     0
 restart_rearranger  default
 restart_iotasks  =     -99
 restart_root     =     -99
 restart_stride   =     -99
 restart_file     =  iced
 pointer_file     =  ./ice.restart_file
 use_restart_time =       T
 ice_ic           =  none
 grid_file        =  /g/data/gv90/da1339/grids/ACCESS-OM3-025_Cgrid.nc
 gridcpl_file     =  unknown_gridcpl_file
 bathymetry_file  =  /g/data/gv90/da1339/grids/ACCESS-OM3-025_topog.nc
 kmt_file         =  /g/data/gv90/da1339/grids/ACCESS-OM3-025_kmt.nc
 conserv_check    =       F
 fyear_init       =    1993
 ycycle           =      31
 atm_data_type    =  ERA5
 atm_data_version =  _undef
 atm_data_dir     =  /g/data/gv90/da1339/afim_input/ERA5/0p25/
 precip_units     =  mks
 oceanmixed_file  =  ORAS_.nc
 BGC coupling is switched OFF
 bgc_data_type    =  default
 fe_data_type     =  default
 ice_data_type    =  uniform
 ice_data_conc    =  parabolic
 ice_data_dist    =  uniform
 bgc_data_dir     =  unknown_bgc_data_dir
 ocn_data_type    =  AFIM
 ocn_data_dir     =  /g/data/gv90/da1339/afim_input/ORAS/daily/sfc/fin/
 restore_ocn      =       T
 restore_ice      =       F
 trestore         =      14
  
 Diagnostic point 1: lat, lon =   80.00    0.00
 Diagnostic point 2: lat, lon =  -45.00   45.00
  
 restart_age      =       F
 restart_FY       =       F
 restart_lvl      =       F
 restart_pond_lvl =       F
 restart_pond_sealvl      F
 restart_pond_topo=       F
 restart_snow     =       F
 restart_iso      =       F
 restart_aero     =       F
 restart_fsd      =       F
 n_iso            =       0
 n_aero           =       1
 n_zaero          =       0
 n_algae          =       0
 n_doc            =       0
 n_dic            =       0
 n_don            =       0
 n_fed            =       0
 n_fep            =       0
  
 (input_zbgc) Reading zbgc_nml
  tr_brine                  =        F
  skl_bgc                   =        F
  restart_bgc               =        F
  tr_bgc_N                  =        F
  tr_bgc_C                  =        F
  tr_bgc_chl                =        F
  tr_bgc_Nit                =        F
  tr_bgc_Am                 =        F
  tr_bgc_Sil                =        F
  tr_bgc_hum                =        F
  tr_bgc_DMS                =        F
  tr_bgc_PON                =        F
  tr_bgc_DON                =        F
  tr_bgc_Fe                 =        F
  n_aero                    =        1
  n_zaero                   =        0
  n_algae                   =        0
  n_doc                     =        0
  n_dic                     =        0
  n_don                     =        0
  n_fed                     =        0
  n_fep                     =        0
  
  ntrcr                     =       11
  nbtrcr                    =        0
  nbtrcr_sw                 =        0
  
  nt_sice                   =        7
  nt_qice                   =        2
  nt_qsno                   =        6
  
 (icepack_write_tracer_flags):
   tr_iage =  F
   tr_FY   =  F
   tr_lvl  =  F
   tr_pond =  F
   tr_pond_lvl  =  F
   tr_pond_topo =  F
   tr_pond_sealvl =  F
   tr_snow    =  F
   tr_fsd     =  F
   tr_iso     =  F
   tr_aero    =  F
   tr_brine   =  F
   tr_zaero   =  F
   tr_bgc_Nit =  F
   tr_bgc_N   =  F
   tr_bgc_DON =  F
   tr_bgc_C   =  F
   tr_bgc_chl =  F
   tr_bgc_Am  =  F
   tr_bgc_Sil =  F
   tr_bgc_DMS =  F
   tr_bgc_Fe  =  F
   tr_bgc_hum =  F
   tr_bgc_PON =  F
 (icepack_write_tracer_sizes):
   fixed parameters: 
   max_algae_out =           3
   max_dic_out   =           1
   max_doc_out   =           3
   max_don_out   =           1
   max_fe_out    =           2
   nmodal1_out   =          10
   nmodal2_out   =           8
   max_iso_out   =           3
   max_aero_out  =           6
   max_nbtrcr_out=          29
   model defined parameters: 
   ncat      =            5
   nilyr     =            4
   nslyr     =            1
   nblyr     =            1
   nfsd      =            1
   n_algae   =            0
   n_DOC     =            0
   n_DON     =            0
   n_DIC     =            0
   n_fed     =            0
   n_fep     =            0
   n_zaero   =            0
   n_aero    =            1
   n_iso     =            0
   ntrcr     =           11
   ntrcr_o   =           10
   nbtrcr    =            0
   nbtrcr_sw =            0
 (icepack_write_tracer_indices):
   nt_Tsfc =            1
   nt_qice =            2
   nt_qsno =            6
   nt_sice =            7
   nt_fbri =           11
   nt_iage =           11
   nt_FY   =           11
   nt_alvl =           11
   nt_vlvl =           11
   nt_apnd =           11
   nt_hpnd =           11
   nt_ipnd =           11
   nt_fsd  =           11
   nt_smice      =           11
   nt_smliq      =           11
   nt_rhos       =           11
   nt_rsnw       =           11
   nt_isosno     =           11
   nt_isoice     =           11
   nt_aero       =           11
   nt_bgc_Nit    =            0
   nt_bgc_Am     =            0
   nt_bgc_Sil    =            0
   nt_bgc_DMSPp  =            0
   nt_bgc_DMSPd  =            0
   nt_bgc_DMS    =            0
   nt_bgc_hum    =            0
   nt_bgc_PON    =            0
   nlt_bgc_Nit   =            0
   nlt_bgc_Am    =            0
   nlt_bgc_Sil   =            0
   nlt_bgc_DMSPp =            0
   nlt_bgc_DMSPd =            0
   nlt_bgc_DMS   =            0
   nlt_bgc_hum   =            0
   nlt_bgc_PON   =            0
   nlt_chl_sw    =            0
   nt_zbgc_frac  =            0
   max_nbtrcr =           29
   bio_index_o(k) =            1           0
   bio_index(k)   =            1           0
   bio_index_o(k) =            2           0
   bio_index(k)   =            2           0
   bio_index_o(k) =            3           0
   bio_index(k)   =            3           0
   bio_index_o(k) =            4           0
   bio_index(k)   =            4           0
   bio_index_o(k) =            5           0
   bio_index(k)   =            5           0
   bio_index_o(k) =            6           0
   bio_index(k)   =            6           0
   bio_index_o(k) =            7           0
   bio_index(k)   =            7           0
   bio_index_o(k) =            8           0
   bio_index(k)   =            8           0
   bio_index_o(k) =            9           0
   bio_index(k)   =            9           0
   bio_index_o(k) =           10           0
   bio_index(k)   =           10           0
   bio_index_o(k) =           11           0
   bio_index(k)   =           11           0
   bio_index_o(k) =           12           0
   bio_index(k)   =           12           0
   bio_index_o(k) =           13           0
   bio_index(k)   =           13           0
   bio_index_o(k) =           14           0
   bio_index(k)   =           14           0
   bio_index_o(k) =           15           0
   bio_index(k)   =           15           0
   bio_index_o(k) =           16           0
   bio_index(k)   =           16           0
   bio_index_o(k) =           17           0
   bio_index(k)   =           17           0
   bio_index_o(k) =           18           0
   bio_index(k)   =           18           0
   bio_index_o(k) =           19           0
   bio_index(k)   =           19           0
   bio_index_o(k) =           20           0
   bio_index(k)   =           20           0
   bio_index_o(k) =           21           0
   bio_index(k)   =           21           0
   bio_index_o(k) =           22           0
   bio_index(k)   =           22           0
   bio_index_o(k) =           23           0
   bio_index(k)   =           23           0
   bio_index_o(k) =           24           0
   bio_index(k)   =           24           0
   bio_index_o(k) =           25           0
   bio_index(k)   =           25           0
   bio_index_o(k) =           26           0
   bio_index(k)   =           26           0
   bio_index_o(k) =           27           0
   bio_index(k)   =           27           0
   bio_index_o(k) =           28           0
   bio_index(k)   =           28           0
   bio_index_o(k) =           29           0
   bio_index(k)   =           29           0
   max_algae =            3
   nt_bgc_N(k)  =            1           0
   nlt_bgc_N(k) =            1           0
   nt_bgc_C(k)  =            1           0
   nlt_bgc_C(k) =            1           0
   nt_bgc_chl(k)  =            1           0
   nlt_bgc_chl(k) =            1           0
   nt_bgc_N(k)  =            2           0
   nlt_bgc_N(k) =            2           0
   nt_bgc_C(k)  =            2           0
   nlt_bgc_C(k) =            2           0
   nt_bgc_chl(k)  =            2           0
   nlt_bgc_chl(k) =            2           0
   nt_bgc_N(k)  =            3           0
   nlt_bgc_N(k) =            3           0
   nt_bgc_C(k)  =            3           0
   nlt_bgc_C(k) =            3           0
   nt_bgc_chl(k)  =            3           0
   nlt_bgc_chl(k) =            3           0
   max_DOC =            3
   nt_bgc_DOC(k)  =            1           0
   nlt_bgc_DOC(k) =            1           0
   nt_bgc_DOC(k)  =            2           0
   nlt_bgc_DOC(k) =            2           0
   nt_bgc_DOC(k)  =            3           0
   nlt_bgc_DOC(k) =            3           0
   max_DON =            1
   nt_bgc_DON(k)  =            1           0
   nlt_bgc_DON(k) =            1           0
   max_DIC =            1
   nt_bgc_DIC(k)  =            1           0
   nlt_bgc_DIC(k) =            1           0
   max_fe =            2
   nt_bgc_Fed(k)  =            1           0
   nlt_bgc_Fed(k) =            1           0
   nt_bgc_Fep(k)  =            1           0
   nlt_bgc_Fep(k) =            1           0
   nt_bgc_Fed(k)  =            2           0
   nlt_bgc_Fed(k) =            2           0
   nt_bgc_Fep(k)  =            2           0
   nlt_bgc_Fep(k) =            2           0
   max_aero =            6
   nt_zaero(k)     =            1           0
   nlt_zaero(k)    =            1           0
   nlt_zaero_sw(k) =            1           0
   nt_zaero(k)     =            2           0
   nlt_zaero(k)    =            2           0
   nlt_zaero_sw(k) =            2           0
   nt_zaero(k)     =            3           0
   nlt_zaero(k)    =            3           0
   nlt_zaero_sw(k) =            3           0
   nt_zaero(k)     =            4           0
   nlt_zaero(k)    =            4           0
   nlt_zaero_sw(k) =            4           0
   nt_zaero(k)     =            5           0
   nlt_zaero(k)    =            5           0
   nlt_zaero_sw(k) =            5           0
   nt_zaero(k)     =            6           0
   nlt_zaero(k)    =            6           0
   nlt_zaero_sw(k) =            6           0
 (init_domain_blocks) Reading domain_nml

Domain Information

  Horizontal domain: nx =   1440
                     ny =   1080
  No. of categories: nc =      5
  No. of ice layers: ni =      4
  No. of snow layers:ns =      1
  Processors:  total    =   1232
  Processor shape       = square-ice
  Distribution type     = rake
  Distribution weight   = latitude
  Distribution wght file= unknown
  ew_boundary_type      = cyclic
  ns_boundary_type      = tripoleT
  maskhalo_dyn          =      F
  maskhalo_remap        =      F
  maskhalo_bound        =      F
  add_mpi_barriers      =      F
  debug_blocks          =      F
  block_size_x,_y       =     20    20
  max_blocks            =     10
  Number of ghost cells =      1

 (ice_read_global_nc) min, max, sum =   -1.41413909065909     
   1.57079632679490        154674.873407807      ulat
 (ice_read_global_nc) min, max, sum =   0.000000000000000E+000
   1.00000000000000        969809.000000000      kmt
(init_domain_distribution) work_unit      =      3551       10
(init_domain_distribution) nocn           =         0    35509 45716047
(init_domain_distribution) work_per_block =         0       11    17082
(proc_decomposition)  Processors (X x Y) =   44 x   28
 (create_distrb_rake) rake in each direction
(proc_decomposition)  Processors (X x Y) =   44 x   28
(init_domain_distribution) total number of blocks is    2813
(init_domain_distribution) NOTE: max_blocks too large: decrease to     8
 
(init_grid1) Block size:
(init_grid1)   nx_block        =       22
(init_grid1)   ny_block        =       22
(init_grid1)   min(max_blocks) =       10
(init_grid1)   max(max_blocks) =       10
 (ice_read_global_nc) min, max, sum =   -1.41413909065909     
   1.57079632679490        154674.873407807      ulat
 (ice_read_global_nc) min, max, sum =   -3.14159265358979     
   3.14153817317468       -21212.0335970371      ulon
 (ice_read_global_nc) min, max, sum =   -1.56665062395225     
   1.56665062395225      -5.154321414124752E-012 angle
 (popgrid_nc) angleT, TLON and TLAT is read from grid file
 (ice_read_global_nc) min, max, sum =   -1.56665062395225     
   1.56665062395225      -5.155431637149377E-012 anglet
 (ice_read_global_nc) min, max, sum =   -3.14159117168622     
   3.14158639039966       -18340.6179116575      tlon
 (ice_read_global_nc) min, max, sum =   -1.41506061219264     
   1.56975660203605        152664.750576705      tlat
 (ice_read_global_nc) min, max, sum =    434193.698365404     
   2782987.26983184        2574236445912.62      htn
 (ice_read_global_nc) min, max, sum =   0.000000000000000E+000
   2782980.64681571        2618637384153.94      hte
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = kmt
 (ice_read_nc_xy) min, max, sum =   1.00000000000000     
   1.00000000000000        969809.000000000      kmt
 (NElatlon) called
  
 (NElatlon) min/max ULON:  -180.000000000000        179.996878502148     
 (NElatlon) min/max ULAT:  -78.4898353983163        89.8944830324473     
 (NElatlon) min/max TLON:  -179.999915093179        179.999641145639     
 (NElatlon) min/max TLAT:  -78.5426346929188        89.9404281594628     
  
 (NElatlon) min/max NLON:  -179.997492114830        179.997664467843     
 (NElatlon) min/max NLAT:  -78.4898620594200        89.8908970326633     
 (NElatlon) min/max ELON:  -180.000000000000        179.998474022129     
 (NElatlon) min/max ELAT:  -78.5426346929188        89.9722568764585     
  
 Bathymetry file: /g/data/gv90/da1339/grids/ACCESS-OM3-025_topog.nc
 (read_seabedstress_bathy) reading Bathymetry
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = Bathymetry
 (ice_read_nc_xy) min, max, sum =  -9999.00000000000     
   5363.46923828125       -2764901829.13953      Bathymetry
 (read_seabedstress_bathy) closing file 
 /g/data/gv90/da1339/grids/ACCESS-OM3-025_topog.nc
  
istep1:         0    idate:  19930101    sec:         0
 (init_hist) Reading icefields_nml
 (init_hist_mechred_2D) Reading icefields_mechred_nml
 (init_hist_pond_2D) Reading icefields_pond_nml
 (init_hist_bgc_2D) Reading icefields_bgc_nml
 (init_hist_drag_2D) Reading icefields_drag_nml
  
 total number of history fields =           59
 max number of history fields   =          800
 The following variables will be written to the history tape: 
          description                     units             variable  frequency   x
 grid cell mean ice thickness              m                 hi           h       1
 ice area  (aggregate)                     1                 aice         h       1
 ice velocity (x)                          m/s               uvelE        h       1
 ice velocity (y)                          m/s               vvelE        h       1
 ice velocity (x)                          m/s               uvelN        h       1
 ice velocity (y)                          m/s               vvelN        h       1
 ice velocity (x)                          m/s               uvel         h       1
 ice velocity (y)                          m/s               vvel         h       1
 atm velocity (x)                          m/s               uatm         h       1
 atm velocity (y)                          m/s               vatm         h       1
 ocean current (x)                         m/s               uocn         h       1
 ocean current (y)                         m/s               vocn         h       1
 atm/ice stress (x)                        N/m^2             strairx      h       1
 atm/ice stress (y)                        N/m^2             strairy      h       1
 sea sfc tilt stress (x)                   N/m^2             strtltx      h       1
 sea sfc tilt stress (y)                   N/m^2             strtlty      h       1
 coriolis stress (x)                       N/m^2             strcorx      h       1
 coriolis stress (y)                       N/m^2             strcory      h       1
 ocean/ice stress (x)                      N/m^2             strocnx      h       1
 ocean/ice stress (y)                      N/m^2             strocny      h       1
 internal ice stress (x)                   N/m^2             strintx      h       1
 internal ice stress (y)                   N/m^2             strinty      h       1
 atm/ice stress (x)                        N/m^2             strairxN     h       1
 atm/ice stress (y)                        N/m^2             strairyN     h       1
 atm/ice stress (x)                        N/m^2             strairxE     h       1
 atm/ice stress (y)                        N/m^2             strairyE     h       1
 sea sfc tilt stress (x)                   N/m^2             strtltxN     h       1
 sea sfc tilt stress (y)                   N/m^2             strtltyN     h       1
 sea sfc tilt stress (x)                   N/m^2             strtltxE     h       1
 sea sfc tilt stress (y)                   N/m^2             strtltyE     h       1
 coriolis stress (x)                       N/m^2             strcorxN     h       1
 coriolis stress (y)                       N/m^2             strcoryN     h       1
 coriolis stress (x)                       N/m^2             strcorxE     h       1
 coriolis stress (y)                       N/m^2             strcoryE     h       1
 ocean/ice stress (x)                      N/m^2             strocnxN     h       1
 ocean/ice stress (y)                      N/m^2             strocnyN     h       1
 ocean/ice stress (x)                      N/m^2             strocnxE     h       1
 ocean/ice stress (y)                      N/m^2             strocnyE     h       1
 internal ice stress (x)                   N/m^2             strintxN     h       1
 internal ice stress (y)                   N/m^2             strintyN     h       1
 internal ice stress (x)                   N/m^2             strintxE     h       1
 internal ice stress (y)                   N/m^2             strintyE     h       1
 compressive ice strength                  N/m               strength     h       1
 strain rate (divergence)                  %/day             divu         h       1
 strain rate (shear)                       %/day             shear        h       1
 strain rate (vorticity)                   %/day             vort         h       1
 coastal (lateral) drag stress (x)         N/m^2             KuxN         h       1
 coastal (lateral) drag stress (y)         N/m^2             KuyN         h       1
 coastal (lateral) drag stress (x)         N/m^2             KuxE         h       1
 coastal (lateral) drag stress (y)         N/m^2             KuyE         h       1
 coastal drag form factor (unitless)       -                 F2N          h       1
 coastal drag form factor (unitless)       -                 F2E          h       1
 norm. principal stress 1                  1                 sig1         h       1
 norm. principal stress 2                  1                 sig2         h       1
 ice pressure                              N/m               sigP         h       1
 volume tendency thermo                    cm/day            dvidtt       h       1
 volume tendency dynamics                  cm/day            dvidtd       h       1
 area tendency thermo                      %/day             daidtt       h       1
 area tendency dynamics                    %/day             daidtd       h       1
  
 arlx, arlxi, brlx, denom1   129.600000000000       7.716049382716050E-003
   720.000000000000       0.992343032159265     
 dt  =    1800.00000000000     
 dt_subcyle =    2.50000000000000     
 tdamp =   162.000000000000     
 halo_dynbundle = T
  
 Pre-computed F2 form factor file: 
 /g/data/gv90/da1339/coastal_drag/form_factors/ADD_high-res_cstln_v7p9_GI_CICE_f
 ree-slip.nc
    pre-computed form factors read-into memory
 Loaded F2 from file: 
 /g/data/gv90/da1339/coastal_drag/form_factors/ADD_high-res_cstln_v7p9_GI_CICE_f
 ree-slip.nc
   
 F2x                                                                            
   -> F2E ; 
 F2y                                                                            
   -> F2N ; map_meth=max
 
  (icepack_init_itd_hist)
  hin_max(n-1) < Cat n < hin_max(n)
   0.000000000000000E+000  < Cat            1  <   0.644507216819426
   0.644507216819426       < Cat            2  <    1.39143349757630
    1.39143349757630       < Cat            3  <    2.47017938195989
    2.47017938195989       < Cat            4  <    4.56728791885049
    4.56728791885049       < Cat            5  <    999.900000000000
 
 AFIM_files was passed year as:         1993
 AFIM_files has file defined as : 
 /g/data/gv90/da1339/afim_input/ORAS/daily/sfc/fin/ORAS_1993.nc
 (init_tides_metadata) pre-open len(tide_data_file)      =          256
 (init_tides_metadata) pre-open len_trim(tide_data_file) =           84
 (init_tides_metadata) pre-open raw tide_data_file       = >
 /g/data/gv90/da1339/afim_input/CATS08_v23/CATS2008_v2023_on_CICE_tgrid_SH50_pro
 to.nc                                                                          
                                                                                
                    <
 (init_tides_metadata) pre-open trim(tide_data_file)     = >
 /g/data/gv90/da1339/afim_input/CATS08_v23/CATS2008_v2023_on_CICE_tgrid_SH50_pro
 to.nc<
 (init_tides_metadata) loaded tide metadata from: 
 /g/data/gv90/da1339/afim_input/CATS08_v23/CATS2008_v2023_on_CICE_tgrid_SH50_pro
 to.nc
 (init_tides_metadata) tide namelist settings:
 (init_tides_metadata)   tide_data_type             = harmonic
 (init_tides_metadata)   tide_data_format           = CICE_TMD3
 (init_tides_metadata)   tide_data_file             = 
 /g/data/gv90/da1339/afim_input/CATS08_v23/CATS2008_v2023_on_CICE_tgrid_SH50_pro
 to.nc
 (init_tides_metadata)   tide_use_currents          =  T
 (init_tides_metadata)   tide_use_ssh               =  F
 (init_tides_metadata)   tide_use_bathymetry_limit  =  T
 (init_tides_metadata)   tide_curr_fac              =    1.00000000000000     
 (init_tides_metadata)   tide_speed_cap [m/s]       =    2.00000000000000     
 (init_tides_metadata)   tide_wct_min [m]           =    20.0000000000000     
 (init_tides_metadata)   tide_wct_full [m]          =    80.0000000000000     
 (init_tides_metadata)   tide_h_eff_min [m]         =    50.0000000000000     
 (init_tides_metadata)   tide_depth_mismatch        =    4.00000000000000     
 (init_tides_metadata)   tide_ramp_days [days]      =    20.0000000000000     
 (init_tides_metadata)   tidal currents are applied to ocean forcing
 (init_tides_metadata)   tidal SSH forcing is disabled
 (init_tides_metadata)   bathymetry-aware current limiter is enabled
 (init_tides_metadata) tide metadata:
 (init_tides_metadata)   tide_nconst               =           10
 (init_tides_metadata)   tide grid                 =         1080        1440
 (init_tides_metadata)   constituent_order         = 
 m2 s2 n2 k2 k1 o1 p1 q1 mf mm
 (init_tides_metadata)   omega(1) [rad/s]         =   1.405188959324732E-004
 (init_tides_metadata)   phase(1) [rad]           =    1.73155754600000     
 (init_tides_metadata)   alpha(1)                 =   0.693000018596649     
 (init_tides_metadata)   amplitude(1)             =   0.244100000000000     
 (init_tides_fields) len_trim(tide_data_file) =           84
 (init_tides_fields) tide_data_file = 
 /g/data/gv90/da1339/afim_input/CATS08_v23/CATS2008_v2023_on_CICE_tgrid_SH50_pro
 to.nc
 (init_tides_fields) raw wct min/max =   0.000000000000000E+000
   8044.00000000000     
 (init_tides_fields) raw cats_mask min/max =   0.000000000000000E+000
   1.00000000000000     
 (init_tides_fields) tide depth limiter settings:
 (init_tides_fields)   tide_use_bathymetry_limit =  T
 (init_tides_fields)   tide_wct_min/full         =    20.0000000000000     
   80.0000000000000     
 (init_tides_fields)   tide_h_eff_min            =    50.0000000000000     
 (init_tides_fields)   tide_depth_mismatch       =    4.00000000000000     
 (init_tides_fields)   bathymetry global min/max  =    11.8057498931885     
   5363.46923828125     
 (init_tides_fields) tide depth limiter local counts valid/tapered/zeroed/mismat
 ch =            0           0        4840           0
 (init_tides_fields) raw hRe(1) min/max =  -0.661934196949005     
   3.30245041847229     
 (init_tides_fields) raw hIm(1) min/max =   -1.35346162319183     
   2.45136332511902     
 (init_tides_fields) raw URe(1) min/max =   -189.420471191406     
   116.945213317871     
 (init_tides_fields) raw UIm(1) min/max =   -134.421051025391     
   256.883789062500     
 (init_tides_fields) raw VRe(1) min/max =   -225.119537353516     
   103.228332519531     
 (init_tides_fields) raw VIm(1) min/max =   -316.059844970703     
   131.827148437500     
 (init_tides_fields) loaded tide coefficient fields from: 
 /g/data/gv90/da1339/afim_input/CATS08_v23/CATS2008_v2023_on_CICE_tgrid_SH50_pro
 to.nc
 (init_tides_fields) master raw/scattered diagnostics complete
 (init_tides_fields) tide_wct       local-block min/max = 
  0.000000000000000E+000  0.000000000000000E+000
 (init_tides_fields) tide_mask      local-block min/max = 
  0.000000000000000E+000  0.000000000000000E+000
 (init_tides_fields) tide_depth_fac local-block min/max = 
  0.000000000000000E+000  0.000000000000000E+000
 (init_tides_fields) tide_h_eff     local-block min/max = 
  0.000000000000000E+000  0.000000000000000E+000
 (init_tides_fields) tide_hRe(1) local-block min/max =   0.000000000000000E+000
  0.000000000000000E+000
 (init_tides_fields) tide_URe(1) local-block min/max =   0.000000000000000E+000
  0.000000000000000E+000
 (init_tides_fields) tide_VRe(1) local-block min/max =   0.000000000000000E+000
  0.000000000000000E+000
 tracer          index  depend  type has_dependents
 hi                 1       0     1       T
 hs                 2       0     1       T
 nt_Tsfc            3       0     1       F
 nt_qice            4       1     2       F
 nt_qsno            8       2     2       F
 nt_sice            9       1     2       F
 nt_fbri           13       0     1       F
 nt_iage           13       0     1       F
 nt_FY             13       0     1       F
 nt_alvl           13       0     1       F
 nt_vlvl           13       0     1       F
 nt_apnd           13       0     1       F
 nt_hpnd           13       0     1       F
 nt_ipnd           13       0     1       F
 nt_smice          13       0     1       F
 nt_smliq          13       0     1       F
 nt_rhos           13       0     1       F
 nt_rsnw           13       0     1       F
 nt_fsd            13       0     1       F
 nt_isosno         13       0     1       F
 nt_isoice         13       0     1       F
  
 Read ./ice.restart_file
 Using restart dump=./restart/iced.1994-10-01-00000.nc
  
istep1:     30624    idate:  19941001    sec:         0
  min/max area, vol ice, vol snow, Tsfc
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = aicen
 (ice_read_nc_xyz) min, max, sum =  1.000714583604483E-011
  0.999955088250839        84128.3501665919      aicen
 (ice_read_nc_xyz) min, max, sum =  1.046280690975240E-011
  0.974377335920790        70197.4645450665      aicen
 (ice_read_nc_xyz) min, max, sum =  1.015918930709745E-011
  0.971972404394886        31756.4522653210      aicen
 (ice_read_nc_xyz) min, max, sum =  1.000603569553282E-011
  0.963468993368101        11921.3251103664      aicen
 (ice_read_nc_xyz) min, max, sum =  1.002718648654153E-011
  0.946426050698649        8813.55757438257      aicen
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = vicen
 (ice_read_nc_xyz) min, max, sum =  1.147752476505878E-013
  0.534042594546502        26573.0564329633      vicen
 (ice_read_nc_xyz) min, max, sum =  7.423242613694371E-012
   1.29181135529996        66138.5391735975      vicen
 (ice_read_nc_xyz) min, max, sum =  1.614604492205187E-011
   2.23598174181112        55610.3107791251      vicen
 (ice_read_nc_xyz) min, max, sum =  2.808926344151713E-011
   3.70547179919822        38472.5938056809      vicen
 (ice_read_nc_xyz) min, max, sum =  4.608108214875426E-011
   13.9385757256767        63500.9677066159      vicen
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = vsnon
 (ice_read_nc_xyz) min, max, sum =  2.699839993251183E-032
  0.132569212580292        5569.18998827471      vsnon
 (ice_read_nc_xyz) min, max, sum =  9.775290339931372E-035
  0.389622086474856        15722.6673031131      vsnon
 (ice_read_nc_xyz) min, max, sum =  9.859221136360061E-035
  0.664373351232005        11414.3160398878      vsnon
 (ice_read_nc_xyz) min, max, sum =  6.506779242484518E-035
  0.879738657405201        5827.88100129260      vsnon
 (ice_read_nc_xyz) min, max, sum =  1.183062707325717E-035
   1.29878122125575        4786.84264006365      vsnon
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = Tsfcn
 (ice_read_nc_xyz) min, max, sum =  -30.7400864527768     
  1.646944647867351E-004  -4209237.78562365      Tsfcn
 (ice_read_nc_xyz) min, max, sum =  -34.3130411748819     
  3.815211947256073E-004  -4455591.38296866      Tsfcn
 (ice_read_nc_xyz) min, max, sum =  -35.8903440028763     
  3.820999122938324E-004  -4529967.84572794      Tsfcn
 (ice_read_nc_xyz) min, max, sum =  -37.1001979578242     
  2.147410746581185E-004  -4584522.72627231      Tsfcn
 (ice_read_nc_xyz) min, max, sum =  -38.1776798164433     
  1.174133133170656E-005  -4637178.10716554      Tsfcn
 min/max sice for each layer
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = sice001
 (ice_read_nc_xyz) min, max, sum =   1.06209365159155     
   31.2522427107754        2669182.09278848      sice001
 (ice_read_nc_xyz) min, max, sum =  0.936958281518663     
   29.7133242738056        2115277.01602249      sice001
 (ice_read_nc_xyz) min, max, sum =   1.10859822728253     
   27.2510564033896        1944573.24316798      sice001
 (ice_read_nc_xyz) min, max, sum =  0.434504171802979     
   27.1742191166716        1863953.45444092      sice001
 (ice_read_nc_xyz) min, max, sum =  0.522904568257448     
   26.4280572768116        1859069.84429018      sice001
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = sice002
 (ice_read_nc_xyz) min, max, sum =   1.12048053452188     
   31.2109532463876        2124005.19099594      sice002
 (ice_read_nc_xyz) min, max, sum =  0.592047429968070     
   29.5968999785188        1560308.07670899      sice002
 (ice_read_nc_xyz) min, max, sum =  0.501299794508996     
   27.2509103830474        1516040.33235340      sice002
 (ice_read_nc_xyz) min, max, sum =  0.208386712773871     
   27.1753350800150        1510841.95535331      sice002
 (ice_read_nc_xyz) min, max, sum =  0.583914600848618     
   26.4166045958333        1494843.90494854      sice002
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = sice003
 (ice_read_nc_xyz) min, max, sum =   1.16274836482531     
   31.5320821941406        2169574.20610410      sice003
 (ice_read_nc_xyz) min, max, sum =  0.403350667538424     
   29.5667945425355        1390795.91760185      sice003
 (ice_read_nc_xyz) min, max, sum =  0.167555314075249     
   27.3930090748829        1397508.86886221      sice003
 (ice_read_nc_xyz) min, max, sum =  0.136474848168888     
   27.3434883569086        1406504.26210198      sice003
 (ice_read_nc_xyz) min, max, sum =  0.158418279511866     
   26.7522844461913        1336835.74954610      sice003
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = sice004
 (ice_read_nc_xyz) min, max, sum =   1.20155815658022     
   33.1775706227286        3140361.91114295      sice004
 (ice_read_nc_xyz) min, max, sum =  0.739878874431349     
   29.7871683785449        1605482.47520794      sice004
 (ice_read_nc_xyz) min, max, sum =  0.408232397913081     
   28.3770715719468        1640235.56614742      sice004
 (ice_read_nc_xyz) min, max, sum =  0.189938978389820     
   29.3782953484223        1711247.13225214      sice004
 (ice_read_nc_xyz) min, max, sum =  0.314514638561417     
   28.4547621149538        1643008.36335751      sice004
 min/max qice for each layer
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = qice001
 (ice_read_nc_xyz) min, max, sum =  -346726200.351901     
  -31823673.9855221       -77643693063064.1      qice001
 (ice_read_nc_xyz) min, max, sum =  -348571440.752962     
  -55195238.1351560       -74677406546010.7      qice001
 (ice_read_nc_xyz) min, max, sum =  -346002106.485443     
  -32923376.6660583       -70113589545595.9      qice001
 (ice_read_nc_xyz) min, max, sum =  -347967852.700542     
  -25097308.7279077       -68496555842272.1      qice001
 (ice_read_nc_xyz) min, max, sum =  -351164192.320988     
  -17896447.1455581       -69417899971890.8      qice001
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = qice002
 (ice_read_nc_xyz) min, max, sum =  -329909868.110564     
  -49628379.9484405       -79352599314288.1      qice002
 (ice_read_nc_xyz) min, max, sum =  -331605027.708469     
  -32979027.9137516       -73857880781785.7      qice002
 (ice_read_nc_xyz) min, max, sum =  -329138858.452570     
  -43461748.9332986       -73555788828593.6      qice002
 (ice_read_nc_xyz) min, max, sum =  -330754341.787033     
  -39192926.9117450       -76486634463166.7      qice002
 (ice_read_nc_xyz) min, max, sum =  -329724267.668568     
  -23863949.5869412       -78262290320953.1      qice002
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = qice003
 (ice_read_nc_xyz) min, max, sum =  -305789715.562178     
  -33996836.5833875       -77107155016102.9      qice003
 (ice_read_nc_xyz) min, max, sum =  -309896693.760276     
  -27588020.9182949       -74885576797378.6      qice003
 (ice_read_nc_xyz) min, max, sum =  -311894249.342621     
  -44712095.1185638       -75886420017823.9      qice003
 (ice_read_nc_xyz) min, max, sum =  -313538369.285660     
  -40853248.2575626       -77868038821213.8      qice003
 (ice_read_nc_xyz) min, max, sum =  -311093092.285339     
  -24943603.4199252       -78561492268576.5      qice003
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = qice004
 (ice_read_nc_xyz) min, max, sum =  -296716613.459463     
  -14949130.1765333       -63927192974540.8      qice004
 (ice_read_nc_xyz) min, max, sum =  -301901744.186549     
  -35030008.4679532       -74539536307109.6      qice004
 (ice_read_nc_xyz) min, max, sum =  -305340618.702713     
  -37720111.4360005       -73631031658830.1      qice004
 (ice_read_nc_xyz) min, max, sum =  -307449555.450416     
  -36148103.0329729       -72652671659204.7      qice004
 (ice_read_nc_xyz) min, max, sum =  -298255545.026983     
  -24410480.0820819       -70788344223959.7      qice004
 min/max qsno for each layer
(ice_read_nc_xyz) fid=    65536, lnrec =        1, varname = qsno001
 (ice_read_nc_xyz) min, max, sum =  -130490309.248702     
  -748875.941137731       -33676143587247.6      qsno001
 (ice_read_nc_xyz) min, max, sum =  -131091190.740969     
  -10991059.0727371       -33798940599629.8      qsno001
 (ice_read_nc_xyz) min, max, sum =  -131518583.928523     
  -6973386.81024008       -33724101838362.3      qsno001
 (ice_read_nc_xyz) min, max, sum =  -132429814.809794     
  -3086226.68835240       -33558353196281.9      qsno001
 (ice_read_nc_xyz) min, max, sum =  -134867442.691220     
  -518838.394922898       -32882792290117.7      qsno001
 min/max velocity components
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = uvel
 (ice_read_nc_xy) min, max, sum = -0.660065855944801     
  0.930782312433823        6356.73682157310      uvel
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = vvel
 (ice_read_nc_xy) min, max, sum = -0.889522017974435     
  0.764448987256695       -241.536539249427      vvel
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = uvelE
 (ice_read_nc_xy) min, max, sum = -0.661270050500910     
  0.944247251696103        6374.25377151254      uvelE
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = vvelN
 (ice_read_nc_xy) min, max, sum = -0.948515409442037     
  0.764821353032955       -238.804951175070      vvelN
 radiation fields
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = scale_factor
 (ice_read_nc_xy) min, max, sum =  5.008751282308693E-007
   1043.10180664062        156178336.744402      scale_factor
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = swvdr
 (ice_read_nc_xy) min, max, sum =  8.512552358297400E-007
   292.068505859375        47380437.0334564      swvdr
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = swvdf
 (ice_read_nc_xy) min, max, sum =  7.296473449969198E-007
   250.344433593750        40611803.1715325      swvdf
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = swidr
 (ice_read_nc_xy) min, max, sum =  9.424611539543548E-007
   323.361560058594        52456912.4298964      swidr
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = swidf
 (ice_read_nc_xy) min, max, sum =  5.168335360394849E-007
   177.327307128906        28766693.9131690      swidf
 min/max ocean stress components
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = strocnxT
 (ice_read_nc_xy) min, max, sum =  -1.10345937144982     
   2.38580626072152       -7449.01523338805      strocnxT
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = strocnyT
 (ice_read_nc_xy) min, max, sum =  -4.98028050454360     
   2.05705232323968       -2222.96568871847      strocnyT
 internal stress components
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stressp_1
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stressp_1
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stressp_3
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stressp_3
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stressp_2
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stressp_2
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stressp_4
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stressp_4
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stressm_1
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stressm_1
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stressm_3
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stressm_3
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stressm_2
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stressm_2
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stressm_4
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stressm_4
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stress12_1
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stress12_1
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stress12_3
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stress12_3
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stress12_2
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stress12_2
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stress12_4
 (ice_read_nc_xy) min, max, sum =  1.797693134862316E+308
 -1.797693134862316E+308  0.000000000000000E+000 stress12_4
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stresspT
 (ice_read_nc_xy) min, max, sum =  -302435.434580464     
   55802.3026733155       -1630634484.81019      stresspT
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stressmT
 (ice_read_nc_xy) min, max, sum =  -89742.4758796980     
   184577.802824630       -231375604.953516      stressmT
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stress12T
 (ice_read_nc_xy) min, max, sum =  9.969209968386869E+036
  9.969209968386869E+036  1.550411534283526E+043 stress12T
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stresspU
 (ice_read_nc_xy) min, max, sum =  9.969209968386869E+036
  9.969209968386869E+036  1.550411534283526E+043 stresspU
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stressmU
 (ice_read_nc_xy) min, max, sum =  9.969209968386869E+036
  9.969209968386869E+036  1.550411534283526E+043 stressmU
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = stress12U
 (ice_read_nc_xy) min, max, sum =  -62284.3429174007     
   81747.1051964410       -48597139.8937350      stress12U
 ice mask for dynamics
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = iceumask
 (ice_read_nc_xy) min, max, sum =   1.00000000000000     
   1.00000000000000        253093.000000000      iceumask
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = icenmask
 (ice_read_nc_xy) min, max, sum =   1.00000000000000     
   1.00000000000000        249158.000000000      icenmask
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = iceemask
 (ice_read_nc_xy) min, max, sum =   1.00000000000000     
   1.00000000000000        249099.000000000      iceemask
 min/max sst, frzmlt
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = sst
 (ice_read_nc_xy) min, max, sum =  -1.94212249554801     
   32.7229809052629        10773502.4960862      sst
(ice_read_nc_xy) fid=    65536, lnrec =        1, varname = frzmlt
 (ice_read_nc_xy) min, max, sum =  -1000.00000000000     
   388.839176403983       -922371262.591017      frzmlt
  
istep1:     30624    idate:  19941001    sec:         0
  
  Find indices of diagnostic points 
  
 found point   1
   lat    lon   TLAT   TLON     i     j   block  task
  80.0    0.0   80.0    0.1     9     8     1   215
  
 found point   2
   lat    lon   TLAT   TLON     i     j   block  task
 -45.0   45.0  -44.9   44.9    21    18     1   665
  
 (calc_timesteps) modified npt from         1 m with dt=       1800.00
 (calc_timesteps)                to      1488 1 with dt=       1800.00
 (calc_timesteps) start time is  1994-10-01:00000
 (calc_timesteps)   end time is  1994-11-01:00000
  
 (init_forcing_atmo) fyear, fyear_init, fyear_final :         1994        1993
        2023
 (init_forcing_atmo) atm_data_type                  : ERA5
  Initial forcing data year =         1994
  Final   forcing data year =         2023
 ERA5_files was passed year as:         1994
 ERA5_files has file defined as : 
 /g/data/gv90/da1339/afim_input/ERA5/0p25/era5_for_cice6_1994.nc
  Set current forcing data year =         1994
  Set current forcing data year =         1994
 AFIM_files was passed year as:         1994
 AFIM_files has file defined as : 
 /g/data/gv90/da1339/afim_input/ORAS/daily/sfc/fin/ORAS_1994.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -1.026503824748295E-018
  (zap_snow_temperature)zqsn:  1.490116119384766E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.222881865810416E-018
  (zap_snow_temperature)zqsn: -1.490116119370697E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.198124595799463E-018
  (zap_snow_temperature)zqsn: -1.490116119351373E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.000000000000000E+000
  (zap_snow_temperature)zqsn:  0.000000000000000E+000
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -2.376778352357047E-018
  (zap_snow_temperature)zqsn:  2.980232238753470E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.136124142848959E-018
  (zap_snow_temperature)zqsn: -1.490116119287237E-008
  
 Finished writing ./history/iceh_inst.1994-10-01-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.912655169289931E-019
  (zap_snow_temperature)zqsn: -1.490116119384766E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.904510999577947E-019
  (zap_snow_temperature)zqsn: -7.450580596929115E-009
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.884720589642488E-029
  (zap_snow_temperature)zqsn: -1.323077716919787E-019
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.846564367016766E-019
  (zap_snow_temperature)zqsn: -1.490116119384766E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -1.173028752024905E-018
  (zap_snow_temperature)zqsn:  1.490116119368982E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -1.788853366920295E-029
  (zap_snow_temperature)zqsn:  1.264207601373675E-019
  
 Finished writing ./history/iceh_inst.1994-10-01-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.657811321412073E-019
  (zap_snow_temperature)zqsn: -1.490116119384766E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -2.876356142966513E-018
  (zap_snow_temperature)zqsn:  3.725290298432860E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -2.068094837643069E-018
  (zap_snow_temperature)zqsn:  1.490116119412244E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.416577981744882E-018
  (zap_snow_temperature)zqsn: -2.235174179077148E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -1.125053463746053E-018
  (zap_snow_temperature)zqsn:  1.490116119365744E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -4.053478700914902E-029
  (zap_snow_temperature)zqsn:  2.986806213099592E-019
  
 Finished writing ./history/iceh_inst.1994-10-01-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.816861597797536E-018
  (zap_snow_temperature)zqsn: -2.980232238769531E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -5.411102830370066E-019
  (zap_snow_temperature)zqsn:  7.450580596738182E-009
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.945286548758639E-018
  (zap_snow_temperature)zqsn: -1.490116119300607E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.583352761809
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.536090744667314E-007
  (zap_snow_temperature)zqsn:  -7741.49759817124
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927783
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.040415985111825E-015
  (zap_snow_temperature)zqsn: -2.922856736662331E-005
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927569
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.234965219424884E-014
  (zap_snow_temperature)zqsn: -1.781114256465481E-004
  
 Finished writing ./history/iceh_inst.1994-10-01-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.581275374757
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.189897779116117E-007
  (zap_snow_temperature)zqsn:  -9185.24005118757
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927771
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.517792518075427E-015
  (zap_snow_temperature)zqsn: -3.740171518613636E-005
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927493
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.792854120818834E-014
  (zap_snow_temperature)zqsn: -2.308086234997130E-004
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.548219677796
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.754274181941185E-006
  (zap_snow_temperature)zqsn:  -32158.2883251086
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   117.108728787001
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.999260882295415E-003
  (zap_snow_temperature)zqsn:  -28831775.6676100
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927660
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.456563820228071E-015
  (zap_snow_temperature)zqsn: -1.147053115734746E-004
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491926875
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.716236321714065E-014
  (zap_snow_temperature)zqsn: -6.603626608568550E-004
  
 Finished writing ./history/iceh_inst.1994-10-01-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.557599369115
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.382960395401464E-006
  (zap_snow_temperature)zqsn:  -25639.5904521495
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927745
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.596934033277982E-015
  (zap_snow_temperature)zqsn: -5.596401219121977E-005
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927505
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.570380293511652E-014
  (zap_snow_temperature)zqsn: -2.224876718251238E-004
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.508020100696
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.208023418684211E-006
  (zap_snow_temperature)zqsn:  -60096.1904184967
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927617
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.198549202478870E-015
  (zap_snow_temperature)zqsn: -1.445665957675918E-004
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491926832
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.896901558575060E-014
  (zap_snow_temperature)zqsn: -6.904584389147551E-004
  
 Finished writing ./history/iceh_inst.1994-10-01-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.551105361037
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.602178532074720E-006
  (zap_snow_temperature)zqsn:  -30152.7961863279
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927740
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.770351862012825E-015
  (zap_snow_temperature)zqsn: -5.954644067541511E-005
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927485
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.694388007065715E-014
  (zap_snow_temperature)zqsn: -2.367370660636994E-004
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.384950886838170E-009
  (zap_snow_temperature)zqsn:  -120.647949397564
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.083804380242519E-018
  (zap_snow_temperature)zqsn: -1.719051459119877E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.074502895219386E-019
  (zap_snow_temperature)zqsn: -7.125018053159832E-009
  
 Finished writing ./history/iceh_inst.1994-10-01-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.373828821706661E-009
  (zap_snow_temperature)zqsn:  -120.647949397564
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.029441420487252E-018
  (zap_snow_temperature)zqsn: -3.224568897723629E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.231555403156245E-018
  (zap_snow_temperature)zqsn: -3.740480295084586E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.364457694616699E-009
  (zap_snow_temperature)zqsn:  -120.647949427366
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.038008464427951E-018
  (zap_snow_temperature)zqsn: -3.242948978416605E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.231701258669652E-019
  (zap_snow_temperature)zqsn: -8.172370994103490E-009
  
 Finished writing ./history/iceh_inst.1994-10-01-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.341994023280041E-009
  (zap_snow_temperature)zqsn:  -120.647949412465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.977567785582363E-018
  (zap_snow_temperature)zqsn: -4.754790269124762E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.957351601209973E-019
  (zap_snow_temperature)zqsn: -8.845975858453124E-009
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.320093396742941E-009
  (zap_snow_temperature)zqsn:  -120.647949412465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.982521018451349E-018
  (zap_snow_temperature)zqsn: -4.779203828628456E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.077193300765591E-018
  (zap_snow_temperature)zqsn: -9.602799985691574E-009
  
 Finished writing ./history/iceh_inst.1994-10-01-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.423313555395801E-009
  (zap_snow_temperature)zqsn:  -120.647949412465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.044493430111343E-018
  (zap_snow_temperature)zqsn: -4.800112930421389E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -5.302229207304438E-019
  (zap_snow_temperature)zqsn:  4.650794075476093E-009
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.540701402038330E-009
  (zap_snow_temperature)zqsn:  -120.647949397564
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.190552772138597E-018
  (zap_snow_temperature)zqsn: -1.843401191961316E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -2.185235504354060E-018
  (zap_snow_temperature)zqsn:  1.882355557260510E-008
  
 Finished writing ./history/iceh_inst.1994-10-01-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.629232695406391E-009
  (zap_snow_temperature)zqsn:  -120.647949427366
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.712274334152062E-018
  (zap_snow_temperature)zqsn: -2.615806531496146E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -3.618801977970512E-019
  (zap_snow_temperature)zqsn:  3.075596025619873E-009
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.715925624684502E-009
  (zap_snow_temperature)zqsn:  -120.647949397564
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.754446688353727E-018
  (zap_snow_temperature)zqsn: -2.645634434505644E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.519667227158434E-018
  (zap_snow_temperature)zqsn: -1.274883074110307E-008
  
 Finished writing ./history/iceh_inst.1994-10-01-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.829069657122277E-009
  (zap_snow_temperature)zqsn:  -120.647949397564
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.991755052475907E-019
  (zap_snow_temperature)zqsn: -4.436699625326853E-009
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax: -1.363158347985222E-019
  (zap_snow_temperature)zqsn:  1.124637344421854E-009
  
istep1:     30648    idate:  19941001    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.950486764293165E-009
  (zap_snow_temperature)zqsn:  -120.647949397564
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.376693573562618E-018
  (zap_snow_temperature)zqsn: -3.463008102240621E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.848797089892720E-018
  (zap_snow_temperature)zqsn: -1.498655333972802E-008
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.24120852926589269E+06   1.65477168892008979E+07
total ice extent(km^2) =    6.86148830222018342E+06   1.89226336416386440E+07
total ice volume (m^3) =    7.91282162472876074E+12   1.82601892820833008E+13
total snw volume (m^3) =    5.39504755148885376E+11   4.60365040545568750E+12
tot kinetic energy (J) =    3.10454523457470820E+13   1.46230848012579562E+14
rms ice speed    (m/s) =        0.09139027197957209       0.12654323917906612
average albedo         =        0.95399418895112176       0.90582468285701612
max ice volume     (m) =       13.95997535649546606       8.41824307216182710
max ice speed    (m/s) =        0.94059825084703708       0.62413146993163782
max strength    (kN/m) =      239.39513032289514172     226.21027189030451154
  
 Finished writing ./history/iceh_inst.1994-10-01-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.259109635893542E-009
  (zap_snow_temperature)zqsn:  -120.647949382663
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.580886852309151E-018
  (zap_snow_temperature)zqsn: -4.995773951538294E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.810035652144986E-019
  (zap_snow_temperature)zqsn: -1.404855024332778E-009
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.627780960184126E-009
  (zap_snow_temperature)zqsn:  -120.647949405015
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.801627775550632E-018
  (zap_snow_temperature)zqsn: -5.047390606877370E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.423805314737292E-018
  (zap_snow_temperature)zqsn: -1.790305952726028E-008
  
 Finished writing ./history/iceh_inst.1994-10-01-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594318328658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.035465031591139E-009
  (zap_snow_temperature)zqsn:  -120.647949397564
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.411054523559072E-018
  (zap_snow_temperature)zqsn: -6.819718225322564E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.738514967486430E-018
  (zap_snow_temperature)zqsn: -1.920135331982621E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.147707429443388E-018
  (zap_snow_temperature)zqsn: -7.294859494504172E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.396922541079043E-018
  (zap_snow_temperature)zqsn: -4.883003216606820E-008
  
 Finished writing ./history/iceh_inst.1994-10-01-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.058682983350218E-018
  (zap_snow_temperature)zqsn: -7.759561279411206E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.120147003524986E-018
  (zap_snow_temperature)zqsn: -5.577602082975877E-008
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.512437498088451E-017
  (zap_snow_temperature)zqsn: -8.456422768751211E-008
  
 Finished writing ./history/iceh_inst.1994-10-01-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594491927825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.873427321123260E-017
  (zap_snow_temperature)zqsn: -9.683374139760406E-008
  
 Finished writing ./history/iceh_inst.1994-10-01-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-01-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-01-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.1969169927402
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.229644727843246E-003
  (zap_snow_temperature)zqsn:  -57264666.6283854
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.3334080680418
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.656543008171999E-003
  (zap_snow_temperature)zqsn:  -57169808.0608723
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   77.3407595215273
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.778893186781150E-003
  (zap_snow_temperature)zqsn:  -56469718.9477290
  
 Finished writing ./history/iceh_inst.1994-10-01-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   45.7332213871747
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.917395982614264E-003
  (zap_snow_temperature)zqsn:  -78436325.8003413
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.499980665656
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.068273642298449E-005
  (zap_snow_temperature)zqsn:  -65683.4369821589
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.5769746818914
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.962641114348216E-003
  (zap_snow_temperature)zqsn:  -57000534.1355791
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   31.6224482861348
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.919477532098103E-003
  (zap_snow_temperature)zqsn:  -88243030.8901021
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   77.1588698792495
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.339161942465228E-003
  (zap_snow_temperature)zqsn:  -56596128.6113192
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.380677026620
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.266042126151257E-005
  (zap_snow_temperature)zqsn:  -148597.080039944
  
 Finished writing ./history/iceh_inst.1994-10-01-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.329705690981
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.673674218117538E-005
  (zap_snow_temperature)zqsn:  -184021.138882063
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594189217075
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.940566854195788E-008
  (zap_snow_temperature)zqsn:  -210.377917116343
  
 Finished writing ./history/iceh_inst.1994-10-01-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594189217075
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.925569206303359E-008
  (zap_snow_temperature)zqsn:  -210.377917173694
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594189217075
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.927542166686761E-008
  (zap_snow_temperature)zqsn:  -210.377917204457
  
 Finished writing ./history/iceh_inst.1994-10-01-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594189217075
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.906744579296477E-008
  (zap_snow_temperature)zqsn:  -210.377917228058
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594189217075
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.876418033814368E-008
  (zap_snow_temperature)zqsn:  -210.377917263857
  
 Finished writing ./history/iceh_inst.1994-10-01-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594189217075
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.819638186041858E-008
  (zap_snow_temperature)zqsn:  -210.377917310416
  
istep1:     30672    idate:  19941002    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594189217075
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.760584712926551E-008
  (zap_snow_temperature)zqsn:  -210.377917341365
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.21915703758110851E+06   1.64690663560649734E+07
total ice extent(km^2) =    6.86468343894446641E+06   1.88891996791756675E+07
total ice volume (m^3) =    7.90129176277836719E+12   1.82070708107312695E+13
total snw volume (m^3) =    5.42593768513340942E+11   4.58916990386536523E+12
tot kinetic energy (J) =    3.66897961336150312E+13   1.38770297925470125E+14
rms ice speed    (m/s) =        0.09941521523877607       0.12345383589424097
average albedo         =        0.88833182533189492       0.91800809081270185
max ice volume     (m) =       13.94392417604473522       8.35478003184507223
max ice speed    (m/s) =        0.89118797170087272       0.62575907925036645
max strength    (kN/m) =      236.24645660581720108     223.97665000962800264
  
 Finished writing ./history/iceh_inst.1994-10-02-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.594189214456
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.733027986772484E-008
  (zap_snow_temperature)zqsn:  -210.379737224478
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   80.0226504431358
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.663193809526873E-003
  (zap_snow_temperature)zqsn:  -54605858.3950295
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   78.8680930493065
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.981484067632092E-003
  (zap_snow_temperature)zqsn:  -55408252.6925930
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.587145694212
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.599133513589786E-007
  (zap_snow_temperature)zqsn:  -5105.48543664135
  
 Finished writing ./history/iceh_inst.1994-10-02-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   53.4574189599790
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.110156706712746E-003
  (zap_snow_temperature)zqsn:  -73068162.9711938
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.579318711602
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.360845435820993E-006
  (zap_snow_temperature)zqsn:  -10545.0818105080
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   83.6888849962157
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.651754016570070E-003
  (zap_snow_temperature)zqsn:  -52057898.7053300
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   83.4206331305623
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.968464313987987E-003
  (zap_snow_temperature)zqsn:  -52244328.3869218
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.575232055097
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.723230936509630E-006
  (zap_snow_temperature)zqsn:  -13385.2263488490
  
 Finished writing ./history/iceh_inst.1994-10-02-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.571681154316
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.033510250441320E-006
  (zap_snow_temperature)zqsn:  -15853.0313737694
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   85.6448026829804
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.630366560304333E-003
  (zap_snow_temperature)zqsn:  -50698575.0313823
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   35.2335880664486
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.159012866195151E-003
  (zap_snow_temperature)zqsn:  -85733360.9655795
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   85.5817074954274
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.942515096223598E-003
  (zap_snow_temperature)zqsn:  -50742424.9248279
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.568747520470
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.281142214756736E-006
  (zap_snow_temperature)zqsn:  -17891.8482235858
  
 Finished writing ./history/iceh_inst.1994-10-02-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   53.6953670564101
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.019003340816688E-003
  (zap_snow_temperature)zqsn:  -72902793.8031361
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.565853302929
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.517012031894368E-006
  (zap_snow_temperature)zqsn:  -19903.2715302162
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   86.1128307982643
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.606236684368471E-003
  (zap_snow_temperature)zqsn:  -50373304.8518222
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   85.2891414258788
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.916751745656308E-003
  (zap_snow_temperature)zqsn:  -50945752.4918428
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.558547512814
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.140683942915827E-006
  (zap_snow_temperature)zqsn:  -24980.6495448611
  
 Finished writing ./history/iceh_inst.1994-10-02-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.549958943210
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.945306281535472E-006
  (zap_snow_temperature)zqsn:  -30949.5336481147
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   85.1739019990568
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.658168645201304E-003
  (zap_snow_temperature)zqsn:  -51025841.5886955
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   84.5821108412784
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.977462672886112E-003
  (zap_snow_temperature)zqsn:  -51437124.6075283
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.532436969913
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.585835117782495E-006
  (zap_snow_temperature)zqsn:  -43126.9546499397
  
 Finished writing ./history/iceh_inst.1994-10-02-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   52.6977404317446
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.203977631067970E-003
  (zap_snow_temperature)zqsn:  -73596124.3547461
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.512666994127
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.523500560129907E-006
  (zap_snow_temperature)zqsn:  -56866.6924219465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   82.3777469184724
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.738843052751863E-003
  (zap_snow_temperature)zqsn:  -52969113.4466001
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   81.6506658401576
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.072797946198487E-003
  (zap_snow_temperature)zqsn:  -53474420.2544073
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.482302425872
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.054434507036638E-005
  (zap_snow_temperature)zqsn:  -77969.4600674594
  
 Finished writing ./history/iceh_inst.1994-10-02-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   79.6731166559935
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.864983300654954E-003
  (zap_snow_temperature)zqsn:  -54848777.3864176
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   27.9640767115262
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.839423854073399E-003
  (zap_snow_temperature)zqsn:  -90785525.9670235
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   78.4779326492652
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.221574735136367E-003
  (zap_snow_temperature)zqsn:  -55679406.3674137
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   78.5201979943820
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.993270093465917E-003
  (zap_snow_temperature)zqsn:  -55650032.7978644
  
 Finished writing ./history/iceh_inst.1994-10-02-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   41.1147406300452
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.102386994805969E-003
  (zap_snow_temperature)zqsn:  -81646077.5569312
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.7844621527898
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.988619577254051E-003
  (zap_snow_temperature)zqsn:  -56856334.4930542
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.0829464006427
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.361157881470932E-003
  (zap_snow_temperature)zqsn:  -58733833.9104814
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   75.0160131900864
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.250087767505632E-003
  (zap_snow_temperature)zqsn:  -58085371.1531537
  
 Finished writing ./history/iceh_inst.1994-10-02-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.4166560264657
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.112113994752534E-003
  (zap_snow_temperature)zqsn:  -58501912.3947269
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   41.6982956578353
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.658994943839400E-003
  (zap_snow_temperature)zqsn:  -81240518.4837176
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   71.6045323646470
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.501918651886564E-003
  (zap_snow_temperature)zqsn:  -60456282.0972177
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   73.1380030941265
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.512199296534289E-003
  (zap_snow_temperature)zqsn:  -59390550.6096439
  
 Finished writing ./history/iceh_inst.1994-10-02-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   17.6754983045706
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.579127712258285E-003
  (zap_snow_temperature)zqsn:  -97935882.1882895
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.0394391603738
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.463460431560959E-003
  (zap_snow_temperature)zqsn:  -66408850.5723234
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.0570276879868
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.539275857713014E-003
  (zap_snow_temperature)zqsn:  -64311686.8974029
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   68.7720465701784
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.611888284351270E-003
  (zap_snow_temperature)zqsn:  -62424803.0746574
  
 Finished writing ./history/iceh_inst.1994-10-02-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   32.4172451806285
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.948775050664529E-003
  (zap_snow_temperature)zqsn:  -87690662.9443668
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   54.5503853843564
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.329716886341508E-003
  (zap_snow_temperature)zqsn:  -72308573.1655800
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.4064611426951
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.530066285682764E-003
  (zap_snow_temperature)zqsn:  -66153777.6350498
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.7691417844565
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.618822577173675E-003
  (zap_snow_temperature)zqsn:  -63816781.8426384
  
 Finished writing ./history/iceh_inst.1994-10-02-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.0680261806192
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.845107601888624E-003
  (zap_snow_temperature)zqsn:  -101832963.164993
  
istep1:     30696    idate:  19941002    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   51.6522383803902
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.429729850251471E-003
  (zap_snow_temperature)zqsn:  -74322727.3703964
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   27.2809274008467
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.302461881782029E-003
  (zap_snow_temperature)zqsn:  -91260301.0749595
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   59.9294040520558
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.453410222572724E-003
  (zap_snow_temperature)zqsn:  -68570262.7719023
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   64.0441623159069
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.514674336779244E-003
  (zap_snow_temperature)zqsn:  -65710588.0736910
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.20464644335396029E+06   1.63990550077328701E+07
total ice extent(km^2) =    6.86415059596110322E+06   1.88641004743967429E+07
total ice volume (m^3) =    7.89751615250208301E+12   1.81563159837527578E+13
total snw volume (m^3) =    5.45492676789655273E+11   4.58081427668373242E+12
tot kinetic energy (J) =    3.00005587655250117E+13   1.36759330300269094E+14
rms ice speed    (m/s) =        0.08991210672116359       0.12272229721761096
average albedo         =        0.96211465610034819       0.90596808435978216
max ice volume     (m) =       13.46533407711570440       8.30878553156368937
max ice speed    (m/s) =        0.93880174874617983       0.71380386529550466
max strength    (kN/m) =      155.16653395520683034     222.04899769647909125
  
 Finished writing ./history/iceh_inst.1994-10-02-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   46.4074907705511
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.251424251027503E-003
  (zap_snow_temperature)zqsn:  -77967722.0642824
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.2760530408065
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.060225216111469E-003
  (zap_snow_temperature)zqsn:  -101688388.657700
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.2608507379680
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.431672266847030E-003
  (zap_snow_temperature)zqsn:  -69729873.9541270
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   62.8183746877918
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.496453644250861E-003
  (zap_snow_temperature)zqsn:  -66562485.9594784
  
 Finished writing ./history/iceh_inst.1994-10-02-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   20.1852154660397
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.291857335360382E-003
  (zap_snow_temperature)zqsn:  -96191678.9554117
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   43.1481463258744
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.005172171415256E-003
  (zap_snow_temperature)zqsn:  -80232901.2664438
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.4336099536104
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.365060199088551E-003
  (zap_snow_temperature)zqsn:  -69609809.7544399
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.1528173584289
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.375588154924874E-003
  (zap_snow_temperature)zqsn:  -66330054.9922391
  
 Finished writing ./history/iceh_inst.1994-10-02-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.2474535887568
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.214419121764345E-003
  (zap_snow_temperature)zqsn:  -102403244.704886
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   39.0247445766603
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.812638768336376E-003
  (zap_snow_temperature)zqsn:  -83098583.0141127
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.9750697684989
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.680343754010453E-003
  (zap_snow_temperature)zqsn:  -99117646.0122886
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   57.9334913459506
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.341523634510130E-003
  (zap_snow_temperature)zqsn:  -69957382.1843912
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   62.7881792434432
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.338790203210438E-003
  (zap_snow_temperature)zqsn:  -66583471.1893918
  
 Finished writing ./history/iceh_inst.1994-10-02-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   35.9415312523832
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.580589682952411E-003
  (zap_snow_temperature)zqsn:  -85241354.6102187
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.3469907333957
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.643489255161320E-003
  (zap_snow_temperature)zqsn:  -103029048.380105
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   57.1214450513277
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.273463608479549E-003
  (zap_snow_temperature)zqsn:  -70521738.1182283
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   62.5837355502200
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.232477741160145E-003
  (zap_snow_temperature)zqsn:  -66725555.4673081
  
 Finished writing ./history/iceh_inst.1994-10-02-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   16.4502084764753
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.525960994430541E-003
  (zap_snow_temperature)zqsn:  -98787434.1130192
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   34.2519424665769
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.351014159105126E-003
  (zap_snow_temperature)zqsn:  -86415585.0245784
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   59.3750489538768
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.170282069222751E-003
  (zap_snow_temperature)zqsn:  -68955528.4780347
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   65.3574853733401
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.031402880518360E-003
  (zap_snow_temperature)zqsn:  -64797854.8152361
  
 Finished writing ./history/iceh_inst.1994-10-02-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   67.1999368955077
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.395309325477226E-003
  (zap_snow_temperature)zqsn:  -63517387.8563600
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.4695331785906
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.357210021065852E-003
  (zap_snow_temperature)zqsn:  -102943883.831543
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   65.1638652327003
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.367145547508827E-003
  (zap_snow_temperature)zqsn:  -64932416.9405780
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   18.9601922324947
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.972007851349691E-003
  (zap_snow_temperature)zqsn:  -97043045.6022608
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.8669466538140
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.223475895125179E-003
  (zap_snow_temperature)zqsn:  -65833749.4145323
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.7532705059479
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.090950234452876E-003
  (zap_snow_temperature)zqsn:  -61742872.0637763
  
 Finished writing ./history/iceh_inst.1994-10-02-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.6115868792537
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.308284523549705E-003
  (zap_snow_temperature)zqsn:  -66011219.3506563
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   61.9160104946283
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.328506331064803E-003
  (zap_snow_temperature)zqsn:  -67189611.0264432
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.3133471804295
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.763721797069478E-003
  (zap_snow_temperature)zqsn:  -102357449.976545
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   60.2813835353864
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.176727961338868E-003
  (zap_snow_temperature)zqsn:  -68325644.0705772
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.8695999983975
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.044589848934862E-003
  (zap_snow_temperature)zqsn:  -63746965.3931137
  
 Finished writing ./history/iceh_inst.1994-10-02-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   61.9543540392155
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.339901658319856E-003
  (zap_snow_temperature)zqsn:  -67162963.0298260
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   18.3496924461344
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.833496310512895E-003
  (zap_snow_temperature)zqsn:  -97467330.7437855
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   62.2465340343945
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.315607681884570E-003
  (zap_snow_temperature)zqsn:  -66959903.7767765
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   60.0128148938565
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.160527003863851E-003
  (zap_snow_temperature)zqsn:  -68512293.9050676
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.8192670243513
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.019384495536185E-003
  (zap_snow_temperature)zqsn:  -63781945.8034163
  
 Finished writing ./history/iceh_inst.1994-10-02-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   62.6254495322482
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.253792384355267E-003
  (zap_snow_temperature)zqsn:  -66696565.0840782
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.2541546740462
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.230613607315143E-003
  (zap_snow_temperature)zqsn:  -103093567.584631
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.6974820838779
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.170035745336877E-003
  (zap_snow_temperature)zqsn:  -65951523.9013465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.0520246817451
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.753691154938892E-003
  (zap_snow_temperature)zqsn:  -96979223.8866808
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   62.7608024742720
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.093760948069388E-003
  (zap_snow_temperature)zqsn:  -66602497.4964305
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.4033207786467
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.867843526172186E-003
  (zap_snow_temperature)zqsn:  -61986080.1252562
  
 Finished writing ./history/iceh_inst.1994-10-02-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   64.8096978487580
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.092480441161856E-003
  (zap_snow_temperature)zqsn:  -65178556.1890702
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.837951508191
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.061876807341941E-004
  (zap_snow_temperature)zqsn:  -5390640.46083771
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.7526021118145
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.002842976640821E-003
  (zap_snow_temperature)zqsn:  -63828276.5843311
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.5689373808462
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.243345362771839E-003
  (zap_snow_temperature)zqsn:  -102179819.899060
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.9643441938886
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.967653068029563E-003
  (zap_snow_temperature)zqsn:  -65766060.0721313
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.186774561071
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.534720418683053E-004
  (zap_snow_temperature)zqsn:  -5148215.41554682
  
 Finished writing ./history/iceh_inst.1994-10-02-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   70.2792613103130
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.914870431046030E-003
  (zap_snow_temperature)zqsn:  -61377318.9745587
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   21.2433319756744
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.676739373529777E-003
  (zap_snow_temperature)zqsn:  -95456309.1435458
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.609126368398
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.911551650527627E-004
  (zap_snow_temperature)zqsn:  -4854689.35649071
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   65.9803714433861
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.792051138848617E-003
  (zap_snow_temperature)zqsn:  -64364961.4542755
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.200553802531
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.124165236072704E-004
  (zap_snow_temperature)zqsn:  -4443659.11831715
  
 Finished writing ./history/iceh_inst.1994-10-02-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   41.5804232180236
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.987993161263890E-003
  (zap_snow_temperature)zqsn:  -81322437.4719380
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.9299618089244
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.188241598500229E-003
  (zap_snow_temperature)zqsn:  -100538955.142034
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.826114826425
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.341583414840923E-004
  (zap_snow_temperature)zqsn:  -4008906.71793106
  
istep1:     30720    idate:  19941003    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   27.3817362359660
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.711886996690628E-003
  (zap_snow_temperature)zqsn:  -91190240.9507283
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   72.2331644796468
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.597456779797415E-003
  (zap_snow_temperature)zqsn:  -60019395.3499351
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   153.535578587216
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.573161688378992E-004
  (zap_snow_temperature)zqsn:  -3515843.59345684
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.20032298167366348E+06   1.63263215896558985E+07
total ice extent(km^2) =    6.86272078957351856E+06   1.88268380047994405E+07
total ice volume (m^3) =    7.89853718467581348E+12   1.81051400616592734E+13
total snw volume (m^3) =    5.48646680388956055E+11   4.56879800842889551E+12
tot kinetic energy (J) =    2.94050269307910117E+13   1.27432886600505031E+14
rms ice speed    (m/s) =        0.08900337100992992       0.11863016456341639
average albedo         =        0.89294502553840260       0.91795431448257836
max ice volume     (m) =       11.10227023632098309       8.27776404130625210
max ice speed    (m/s) =        1.12753314571380803       0.73924985166693058
max strength    (kN/m) =      154.99248616455375327     220.38580327210672749
  
 Finished writing ./history/iceh_inst.1994-10-03-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   51.7279912850924
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.986914176548862E-003
  (zap_snow_temperature)zqsn:  -74270080.6166865
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.144688124294
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.982150546844167E-004
  (zap_snow_temperature)zqsn:  -3092524.64737849
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   73.6608238275413
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.453170650146903E-003
  (zap_snow_temperature)zqsn:  -59027200.6563353
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.689990640658
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.520843628622623E-004
  (zap_snow_temperature)zqsn:  -2713550.30455535
  
 Finished writing ./history/iceh_inst.1994-10-03-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   60.0373341892080
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.019148019304095E-003
  (zap_snow_temperature)zqsn:  -68495253.4851843
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   17.5353120609841
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.244248862722770E-003
  (zap_snow_temperature)zqsn:  -98033308.8238573
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.977621177696
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.317994633330120E-004
  (zap_snow_temperature)zqsn:  -2513652.83392500
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   25.3849780616007
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.945553651462788E-003
  (zap_snow_temperature)zqsn:  -92577947.9467487
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   72.0474659881516
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.432044106071732E-003
  (zap_snow_temperature)zqsn:  -60148452.0875544
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.173346431847
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.190887019725996E-004
  (zap_snow_temperature)zqsn:  -2377627.69679516
  
 Finished writing ./history/iceh_inst.1994-10-03-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   64.1413134261940
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.078647996874389E-003
  (zap_snow_temperature)zqsn:  -65643069.9950637
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.210616301182
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.185967588233628E-004
  (zap_snow_temperature)zqsn:  -2351725.88300449
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.5590097130210
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.447389548357249E-003
  (zap_snow_temperature)zqsn:  -61877879.4296447
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.139251387369
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.251114746107879E-004
  (zap_snow_temperature)zqsn:  -2401323.07080638
  
 Finished writing ./history/iceh_inst.1994-10-03-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.2588444685899
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.120076578391150E-003
  (zap_snow_temperature)zqsn:  -66256368.2712194
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   17.0336806294619
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.305079239416906E-003
  (zap_snow_temperature)zqsn:  -98381932.6361365
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.112429190542
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.306470327497231E-004
  (zap_snow_temperature)zqsn:  -2419963.96115714
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.8760263377167
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.786765089660490E-003
  (zap_snow_temperature)zqsn:  -94321619.2158136
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   72.6448389614786
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.503878270427741E-003
  (zap_snow_temperature)zqsn:  -59733289.8185516
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.190137905734
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.286823887419119E-004
  (zap_snow_temperature)zqsn:  -2365957.95827297
  
 Finished writing ./history/iceh_inst.1994-10-03-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   73.3332525100220
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.188380234757655E-003
  (zap_snow_temperature)zqsn:  -59254856.1705849
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.461964827253
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.072770438696740E-004
  (zap_snow_temperature)zqsn:  -2177043.68435600
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.6272901191044
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.459516971422807E-003
  (zap_snow_temperature)zqsn:  -58355525.9130248
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.675561480018
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.902205499043421E-004
  (zap_snow_temperature)zqsn:  -2028598.28261700
  
 Finished writing ./history/iceh_inst.1994-10-03-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.725645486346
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.873834005000778E-004
  (zap_snow_temperature)zqsn:  -1993790.89989903
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   55.4781440154247
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.964124180635813E-003
  (zap_snow_temperature)zqsn:  -71663799.4721601
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.9322692532403
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.468989202309150E-003
  (zap_snow_temperature)zqsn:  -56753611.5143830
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.744316338744
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.865516284557561E-004
  (zap_snow_temperature)zqsn:  -1980815.03089938
  
 Finished writing ./history/iceh_inst.1994-10-03-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.0077240907745
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.073645753033981E-003
  (zap_snow_temperature)zqsn:  -92145151.9113935
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.773632422990
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.863739226478030E-004
  (zap_snow_temperature)zqsn:  -1960440.93867006
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   86.5790755128240
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.482713178035187E-003
  (zap_snow_temperature)zqsn:  -50049274.1000976
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.922653093375
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.780708270132323E-004
  (zap_snow_temperature)zqsn:  -1856874.55316620
  
 Finished writing ./history/iceh_inst.1994-10-03-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.8690383409734
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.158181851354788E-003
  (zap_snow_temperature)zqsn:  -61662415.7337903
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.066572089116
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.680457197923291E-004
  (zap_snow_temperature)zqsn:  -1756853.72950649
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   99.0207072640952
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.402273129112552E-003
  (zap_snow_temperature)zqsn:  -41402588.8655991
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.325150153123
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.515818026857659E-004
  (zap_snow_temperature)zqsn:  -1577147.14658262
  
 Finished writing ./history/iceh_inst.1994-10-03-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.543921848304
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.371646310120542E-004
  (zap_snow_temperature)zqsn:  -1425105.19386559
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.785670172352
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.216416174020976E-004
  (zap_snow_temperature)zqsn:  -1257094.94361903
  
 Finished writing ./history/iceh_inst.1994-10-03-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-03-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-03-39600.nc
  
istep1:     30744    idate:  19941003    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   99.9194960498222
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.748296447088652E-003
  (zap_snow_temperature)zqsn:  -40777948.6352946
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.20135334401131421E+06   1.62629389458397254E+07
total ice extent(km^2) =    6.86268648411130067E+06   1.87970300268190242E+07
total ice volume (m^3) =    7.90107288787667871E+12   1.80581905917167031E+13
total snw volume (m^3) =    5.50966735426834473E+11   4.56243860332227441E+12
tot kinetic energy (J) =    2.72721391207347266E+13   1.39118207663620891E+14
rms ice speed    (m/s) =        0.08569685427682451       0.12410475350728636
average albedo         =        0.96608626908374284       0.90580283574716081
max ice volume     (m) =        9.99009076133223495       8.23326702669164945
max ice speed    (m/s) =        0.77193473221722586       0.76819191611221815
max strength    (kN/m) =      155.34735739280785083     218.41724262594382822
  
 Finished writing ./history/iceh_inst.1994-10-03-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-03-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-03-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-03-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-03-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   55.7270919589642
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.371886014412114E-003
  (zap_snow_temperature)zqsn:  -71490785.6303591
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   67.0209004894669
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.750497048489474E-003
  (zap_snow_temperature)zqsn:  -63641814.5778303
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   70.8163590491390
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.186888429269760E-003
  (zap_snow_temperature)zqsn:  -61004046.7880294
  
 Finished writing ./history/iceh_inst.1994-10-03-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   33.1107836355013
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.373727756521730E-003
  (zap_snow_temperature)zqsn:  -87208667.5889993
  
 Finished writing ./history/iceh_inst.1994-10-03-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-03-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-03-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-03-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-03-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-03-82800.nc
  
istep1:     30768    idate:  19941004    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   72.4235369652982
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.007642165599184E-003
  (zap_snow_temperature)zqsn:  -59887090.2798570
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.2923181142950
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.578163467790331E-003
  (zap_snow_temperature)zqsn:  -62063224.7569273
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.22280613093898259E+06   1.62088971098031066E+07
total ice extent(km^2) =    6.87641590201194491E+06   1.87736079493899457E+07
total ice volume (m^3) =    7.90607238740606348E+12   1.80173039454795078E+13
total snw volume (m^3) =    5.52891641039115234E+11   4.54959677021220117E+12
tot kinetic energy (J) =    3.10349132553969961E+13   1.42805787258002031E+14
rms ice speed    (m/s) =        0.09138564662780099       0.12588428954291309
average albedo         =        0.89520618252870132       0.91405895895669620
max ice volume     (m) =       10.01511649334446474       8.16316723304344372
max ice speed    (m/s) =        0.96777468272115041       0.76142855356476613
max strength    (kN/m) =      156.69563954854677945     215.82209879862489288
  
 Finished writing ./history/iceh_inst.1994-10-04-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   47.9336094224326
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.415478291600410E-003
  (zap_snow_temperature)zqsn:  -76907100.1235978
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   32.4260472540817
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.573842537678715E-003
  (zap_snow_temperature)zqsn:  -87684545.6793583
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.2986316654919
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.951778161974828E-003
  (zap_snow_temperature)zqsn:  -57193976.9651164
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   77.9429510386798
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.512306327926025E-003
  (zap_snow_temperature)zqsn:  -56051207.8871383
  
 Finished writing ./history/iceh_inst.1994-10-04-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   86.8987046334496
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.379011142733481E-003
  (zap_snow_temperature)zqsn:  -49827138.2538452
  
 Finished writing ./history/iceh_inst.1994-10-04-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   50.1352500128080
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.309251557961536E-003
  (zap_snow_temperature)zqsn:  -75377003.9460987
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.5609557657064
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.790238311572632E-003
  (zap_snow_temperature)zqsn:  -66046406.9619494
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   94.3861422016113
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.186949344612367E-003
  (zap_snow_temperature)zqsn:  -44623518.8927242
  
 Finished writing ./history/iceh_inst.1994-10-04-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   70.8100273737258
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.800935257283499E-003
  (zap_snow_temperature)zqsn:  -61008447.1758081
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   90.0236353073984
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.214765291257404E-003
  (zap_snow_temperature)zqsn:  -47655373.9340643
  
 Finished writing ./history/iceh_inst.1994-10-04-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   53.2376179998796
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.335997313731111E-003
  (zap_snow_temperature)zqsn:  -73220920.2424437
  
 Finished writing ./history/iceh_inst.1994-10-04-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-04-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-04-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-04-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-04-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-04-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-04-39600.nc
  
istep1:     30792    idate:  19941004    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.25631845231367648E+06   1.61733652373117078E+07
total ice extent(km^2) =    6.90499189590306208E+06   1.87655759832271934E+07
total ice volume (m^3) =    7.91175350527508398E+12   1.79811580802965937E+13
total snw volume (m^3) =    5.56346974287390381E+11   4.54366461930356055E+12
tot kinetic energy (J) =    3.48289960684262109E+13   1.33857363937695062E+14
rms ice speed    (m/s) =        0.09676933524287380       0.12199530233220605
average albedo         =        0.96867130469676332       0.89678711894366925
max ice volume     (m) =        9.56207911966354729       8.09379840867129374
max ice speed    (m/s) =        1.01412750178866662       0.73540730485906358
max strength    (kN/m) =      157.29308692545779991     213.29082684831732308
  
 Finished writing ./history/iceh_inst.1994-10-04-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   44.4763451116260
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.913381253176498E-003
  (zap_snow_temperature)zqsn:  -79309829.6743222
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.2910723182991
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.119945217390291E-003
  (zap_snow_temperature)zqsn:  -57199230.5602285
  
 Finished writing ./history/iceh_inst.1994-10-04-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   46.1807983293924
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.812186059983607E-003
  (zap_snow_temperature)zqsn:  -78125268.7770389
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   36.5259972169724
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.025478656321550E-003
  (zap_snow_temperature)zqsn:  -84835162.4541485
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.9956701945413
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.663135979968943E-003
  (zap_snow_temperature)zqsn:  -56709549.1281977
  
 Finished writing ./history/iceh_inst.1994-10-04-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   46.2311307257822
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.632233145760062E-003
  (zap_snow_temperature)zqsn:  -78090288.7681959
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.6124949516446
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.856049980173703E-003
  (zap_snow_temperature)zqsn:  -96589708.2585060
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   72.7754925516053
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.116540012850415E-003
  (zap_snow_temperature)zqsn:  -59642488.1864854
  
 Finished writing ./history/iceh_inst.1994-10-04-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   42.1573728311852
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.040427536475563E-003
  (zap_snow_temperature)zqsn:  -80921469.0297829
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   45.2895076279718
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.464915732340311E-003
  (zap_snow_temperature)zqsn:  -78744697.9887121
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.1520962823496
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.994511764697899E-003
  (zap_snow_temperature)zqsn:  -102469516.125693
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   68.6036262617483
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.659542576086395E-003
  (zap_snow_temperature)zqsn:  -62541851.8206102
  
 Finished writing ./history/iceh_inst.1994-10-04-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   45.2389339031191
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.356267237552613E-003
  (zap_snow_temperature)zqsn:  -78779845.7160103
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   18.1436113494920
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.106945174941400E-003
  (zap_snow_temperature)zqsn:  -97610552.9843301
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   36.1305687994541
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.537535666683929E-003
  (zap_snow_temperature)zqsn:  -85109977.2957554
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.8655962925573
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.322710577123573E-003
  (zap_snow_temperature)zqsn:  -63749747.8885985
  
 Finished writing ./history/iceh_inst.1994-10-04-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   45.3975758532529
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.318849337441525E-003
  (zap_snow_temperature)zqsn:  -78669592.7335063
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.2687848641243
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.495942393166817E-003
  (zap_snow_temperature)zqsn:  -100998459.895131
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   56.1789897859232
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.238793762288048E-003
  (zap_snow_temperature)zqsn:  -71176725.6785791
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.4515420665753
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.195278533882908E-003
  (zap_snow_temperature)zqsn:  -64037507.2945715
  
 Finished writing ./history/iceh_inst.1994-10-04-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   23.8587814495742
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.961309511504443E-003
  (zap_snow_temperature)zqsn:  -93638624.0681749
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   46.0358523535593
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.223164373860426E-003
  (zap_snow_temperature)zqsn:  -78226003.3313234
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   54.8106432175426
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.042117610698079E-003
  (zap_snow_temperature)zqsn:  -72127699.1766722
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   65.7498545729430
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.867769108844343E-003
  (zap_snow_temperature)zqsn:  -64525166.0688961
  
 Finished writing ./history/iceh_inst.1994-10-04-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   47.0366874980698
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.188272058940482E-003
  (zap_snow_temperature)zqsn:  -77530442.9225914
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.7780541949312
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.902879658714148E-003
  (zap_snow_temperature)zqsn:  -101339507.895607
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   23.0557712312159
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.562105818839816E-003
  (zap_snow_temperature)zqsn:  -94196700.1097296
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   54.7215204384573
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.951779539352879E-003
  (zap_snow_temperature)zqsn:  -72189637.7256809
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   65.6275736867051
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.694593640850018E-003
  (zap_snow_temperature)zqsn:  -64610148.8392137
  
 Finished writing ./history/iceh_inst.1994-10-04-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   49.6429832313921
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.150367933246842E-003
  (zap_snow_temperature)zqsn:  -75719119.5138471
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   56.2339460345205
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.849469814743910E-003
  (zap_snow_temperature)zqsn:  -71138532.1849289
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.8339193705513
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.456319877318806E-003
  (zap_snow_temperature)zqsn:  -63771762.7158543
  
 Finished writing ./history/iceh_inst.1994-10-04-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.5016367386922
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.400294312759893E-003
  (zap_snow_temperature)zqsn:  -93191852.4993437
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   53.9253902915797
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.064499853248330E-003
  (zap_snow_temperature)zqsn:  -72742932.2551579
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.7366417747846
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.861878440499586E-003
  (zap_snow_temperature)zqsn:  -99978328.6993602
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   59.2313442981458
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.664172813908699E-003
  (zap_snow_temperature)zqsn:  -69055400.3396747
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.1844859744369
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.032605464035095E-003
  (zap_snow_temperature)zqsn:  -62138165.9374858
  
 Finished writing ./history/iceh_inst.1994-10-04-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.444878233858
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.835403200694422E-005
  (zap_snow_temperature)zqsn:  -103978.525033623
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.6695393587794
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.947484610727425E-003
  (zap_snow_temperature)zqsn:  -69445843.5364355
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   27.6642875643809
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.165331177921406E-003
  (zap_snow_temperature)zqsn:  -90993873.4285066
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   61.3087966032437
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.440154573024323E-003
  (zap_snow_temperature)zqsn:  -67611612.5366777
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.459229055866
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.576012844016834E-005
  (zap_snow_temperature)zqsn:  -94004.9907543229
  
 Finished writing ./history/iceh_inst.1994-10-04-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.0092770290312
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.335259259623734E-003
  (zap_snow_temperature)zqsn:  -93534032.6503639
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.473440981582
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.333977041616365E-005
  (zap_snow_temperature)zqsn:  -84127.9866202057
  
istep1:     30816    idate:  19941005    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.7736352365875
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.800160072026120E-003
  (zap_snow_temperature)zqsn:  -65898598.9832764
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.4281422608765
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.204611055253901E-003
  (zap_snow_temperature)zqsn:  -66138709.6915361
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.487854812478
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.109414324090305E-005
  (zap_snow_temperature)zqsn:  -74110.6624241896
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.29506165728247818E+06   1.61367885497470424E+07
total ice extent(km^2) =    6.92957328817831632E+06   1.87396088287770376E+07
total ice volume (m^3) =    7.91989024990614453E+12   1.79489406347684531E+13
total snw volume (m^3) =    5.62160533267093506E+11   4.53637811137238086E+12
tot kinetic energy (J) =    3.83513418209977812E+13   1.29022926031504312E+14
rms ice speed    (m/s) =        0.10148080876872670       0.11987853466017799
average albedo         =        0.89285895501069368       0.91566894212210115
max ice volume     (m) =        8.56437859440168836       8.04289285926960673
max ice speed    (m/s) =        0.99425430242684265       0.77498997393155866
max strength    (kN/m) =      158.25374484859347035     210.90241306929047482
  
 Finished writing ./history/iceh_inst.1994-10-05-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.2465329139971
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.840406727124020E-003
  (zap_snow_temperature)zqsn:  -89199264.5554303
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.499606397096
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.511817306059303E-006
  (zap_snow_temperature)zqsn:  -65943.5461465338
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   68.5132797458510
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.704061719077811E-003
  (zap_snow_temperature)zqsn:  -62604640.8422285
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   27.1190337715413
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.102908254569129E-003
  (zap_snow_temperature)zqsn:  -91372813.9094542
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   65.3431940750033
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.058752517563649E-003
  (zap_snow_temperature)zqsn:  -64807786.9817542
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.512997567951
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.845422994883198E-006
  (zap_snow_temperature)zqsn:  -56636.9502256611
  
 Finished writing ./history/iceh_inst.1994-10-05-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.529643357755
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.006298181558849E-006
  (zap_snow_temperature)zqsn:  -45068.4592274554
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   75.1788837776877
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.600296786978246E-003
  (zap_snow_temperature)zqsn:  -57972179.3521826
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   33.6376781751319
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.688261992704932E-003
  (zap_snow_temperature)zqsn:  -86842486.4218468
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   67.3916253187349
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.918714606740969E-003
  (zap_snow_temperature)zqsn:  -63384168.2359856
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.547744569875
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.158790027331224E-006
  (zap_snow_temperature)zqsn:  -32488.4788285386
  
 Finished writing ./history/iceh_inst.1994-10-05-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   31.7293236063995
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.077001664657205E-003
  (zap_snow_temperature)zqsn:  -88168754.6800245
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.519389851150
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.383288478735730E-006
  (zap_snow_temperature)zqsn:  -52194.4412480111
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   86.8302633095970
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.452569189544270E-003
  (zap_snow_temperature)zqsn:  -49874703.6050962
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   77.0560928320438
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.796663246997996E-003
  (zap_snow_temperature)zqsn:  -56667556.6035862
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.480937264462
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.249998286373765E-006
  (zap_snow_temperature)zqsn:  -78918.2199439992
  
 Finished writing ./history/iceh_inst.1994-10-05-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   48.5629484855661
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.205174785403216E-003
  (zap_snow_temperature)zqsn:  -76469722.0615012
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.461318551214
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.062202151339903E-005
  (zap_snow_temperature)zqsn:  -92552.8332770640
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   92.9339419920968
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.371535994532094E-003
  (zap_snow_temperature)zqsn:  -45632768.9943325
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   83.9919978641040
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.739077960213202E-003
  (zap_snow_temperature)zqsn:  -51847241.3244050
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.465900874682
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.016624382883880E-005
  (zap_snow_temperature)zqsn:  -89368.2101133242
  
 Finished writing ./history/iceh_inst.1994-10-05-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.483151583549
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.695122356575308E-006
  (zap_snow_temperature)zqsn:  -77379.3124650835
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   94.0034378956685
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.329921736543750E-003
  (zap_snow_temperature)zqsn:  -44889490.7312683
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   87.8165893775411
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.696640942260565E-003
  (zap_snow_temperature)zqsn:  -49189226.7143965
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.268203404215
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.274796530703992E-004
  (zap_snow_temperature)zqsn:  -3006683.99813893
  
 Finished writing ./history/iceh_inst.1994-10-05-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.617611745545
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.429593997278176E-004
  (zap_snow_temperature)zqsn:  -1373892.18908143
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   110.781274949502
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.027961193478823E-003
  (zap_snow_temperature)zqsn:  -33229229.5355948
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   108.492485924727
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.323426761893744E-003
  (zap_snow_temperature)zqsn:  -34819892.1320330
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.559428455104
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.433093244949000E-006
  (zap_snow_temperature)zqsn:  -24368.4122717786
  
 Finished writing ./history/iceh_inst.1994-10-05-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   153.303390346039
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.512691703724923E-004
  (zap_snow_temperature)zqsn:  -3677209.77731006
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.570450862229
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.603067215806780E-006
  (zap_snow_temperature)zqsn:  -16708.0597680104
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.311872940771
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.982623318247614E-004
  (zap_snow_temperature)zqsn:  -5061274.54362290
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   124.590877549206
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.561716342643151E-004
  (zap_snow_temperature)zqsn:  -23631831.9208529
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.569821329489
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.587048752973378E-006
  (zap_snow_temperature)zqsn:  -17145.5724317241
  
 Finished writing ./history/iceh_inst.1994-10-05-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.671020693396
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.131506550110574E-004
  (zap_snow_temperature)zqsn:  -5506654.03850375
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.570215250293
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.549751526552490E-006
  (zap_snow_temperature)zqsn:  -16871.8053512980
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.400157101314
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.184383217935334E-004
  (zap_snow_temperature)zqsn:  -5694898.81772861
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   131.057648021223
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.024055700833418E-004
  (zap_snow_temperature)zqsn:  -19137555.7782105
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.571638814961
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.448286929961501E-006
  (zap_snow_temperature)zqsn:  -15882.4563785648
  
 Finished writing ./history/iceh_inst.1994-10-05-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.258273273517
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.703633611784781E-004
  (zap_snow_temperature)zqsn:  -7183465.24037126
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.570241467925
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.529721234381644E-006
  (zap_snow_temperature)zqsn:  -16853.5846213110
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.047068468553
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.221443117250705E-004
  (zap_snow_temperature)zqsn:  -8720208.35572499
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.517828824788
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.196036799267938E-004
  (zap_snow_temperature)zqsn:  -9088019.32334854
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.569921653182
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.544271530561766E-006
  (zap_snow_temperature)zqsn:  -17075.8494718222
  
 Finished writing ./history/iceh_inst.1994-10-05-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.695145819170
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.489296097807639E-004
  (zap_snow_temperature)zqsn:  -9659767.55859292
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.571800474802
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.407558790701373E-006
  (zap_snow_temperature)zqsn:  -15770.1060224110
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.007452282950
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.593091796406813E-004
  (zap_snow_temperature)zqsn:  -10137700.8123956
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.376288292566
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.344336423483476E-004
  (zap_snow_temperature)zqsn:  -5016507.16243276
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.574877581344
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.199522771466381E-006
  (zap_snow_temperature)zqsn:  -13631.5785178737
  
 Finished writing ./history/iceh_inst.1994-10-05-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   143.292846737492
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.805508102765036E-004
  (zap_snow_temperature)zqsn:  -10634337.3743780
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.578554320366
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.890175148500274E-007
  (zap_snow_temperature)zqsn:  -11076.3184322724
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   142.849307316206
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.962562500736120E-004
  (zap_snow_temperature)zqsn:  -10942588.4013831
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.022622991193
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.458193530115005E-004
  (zap_snow_temperature)zqsn:  -7347237.47358037
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.582996180629
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.241543980507385E-007
  (zap_snow_temperature)zqsn:  -7989.31438677978
  
 Finished writing ./history/iceh_inst.1994-10-05-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   143.596995209541
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.821879740672261E-004
  (zap_snow_temperature)zqsn:  -10422960.2692732
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583726240
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.287304038909066E-007
  (zap_snow_temperature)zqsn:  -6886.00193795196
  
istep1:     30840    idate:  19941005    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.340879959650
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.675288300991602E-004
  (zap_snow_temperature)zqsn:  -9905975.24564250
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583724692
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.328801556831055E-007
  (zap_snow_temperature)zqsn:  -6886.00301387085
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.32267117442645784E+06   1.61149706217128932E+07
total ice extent(km^2) =    6.94259801193341799E+06   1.87253022901517488E+07
total ice volume (m^3) =    7.92978932795389063E+12   1.79282230941640312E+13
total snw volume (m^3) =    5.69123789884680908E+11   4.53234301594292188E+12
tot kinetic energy (J) =    3.89472322436485781E+13   1.13271440667114203E+14
rms ice speed    (m/s) =        0.10218815181810911       0.11238650938515275
average albedo         =        0.97407781029711227       0.89648832252459787
max ice volume     (m) =        8.49450908437811236       8.01654556881338110
max ice speed    (m/s) =        0.95534788594252240       0.79671940202363400
max strength    (kN/m) =      194.23253786157863487     208.92359979521464197
  
 Finished writing ./history/iceh_inst.1994-10-05-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.235447714130
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.460890222327037E-004
  (zap_snow_temperature)zqsn:  -9284268.54763423
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583723956
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.319603376515199E-007
  (zap_snow_temperature)zqsn:  -6886.00352479162
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.081622756083
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.255346878077196E-004
  (zap_snow_temperature)zqsn:  -8696193.81697728
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   124.518204866262
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.477861744161995E-004
  (zap_snow_temperature)zqsn:  -23682337.9820452
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583718370
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.308838780200012E-007
  (zap_snow_temperature)zqsn:  -6886.00740721324
  
 Finished writing ./history/iceh_inst.1994-10-05-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.750757730411
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.089929678754427E-004
  (zap_snow_temperature)zqsn:  -8231158.39251930
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583726348
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.297812303307413E-007
  (zap_snow_temperature)zqsn:  -6886.00186282027
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   116.489256920193
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.088760604251221E-003
  (zap_snow_temperature)zqsn:  -29262296.2256046
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583715220
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.269526531729928E-007
  (zap_snow_temperature)zqsn:  -6886.00959654212
  
 Finished writing ./history/iceh_inst.1994-10-05-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   111.647410124360
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.285784805222744E-004
  (zap_snow_temperature)zqsn:  -32627282.9117720
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583723021
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.275621959972638E-007
  (zap_snow_temperature)zqsn:  -6886.00417467685
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   126.770843041726
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.948994796265935E-004
  (zap_snow_temperature)zqsn:  -22116799.5028615
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583718176
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.265115626570286E-007
  (zap_snow_temperature)zqsn:  -6886.00754198250
  
 Finished writing ./history/iceh_inst.1994-10-05-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   116.623578776518
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.640220791727748E-004
  (zap_snow_temperature)zqsn:  -29168945.2218957
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583723375
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.254047227911467E-007
  (zap_snow_temperature)zqsn:  -6886.00392865673
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583721485
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.252288895937724E-007
  (zap_snow_temperature)zqsn:  -6886.00524238105
  
 Finished writing ./history/iceh_inst.1994-10-05-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   116.224262624163
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.706284343624056E-004
  (zap_snow_temperature)zqsn:  -29446461.9614595
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   114.548864285517
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.119094001453823E-003
  (zap_snow_temperature)zqsn:  -30610830.2988517
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583709260
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.264660721542124E-007
  (zap_snow_temperature)zqsn:  -6886.01373876290
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583726422
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.293693941568764E-007
  (zap_snow_temperature)zqsn:  -6886.00181150025
  
 Finished writing ./history/iceh_inst.1994-10-05-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583726456
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.322143343187751E-007
  (zap_snow_temperature)zqsn:  -6886.00178739939
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583726501
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.357089120735901E-007
  (zap_snow_temperature)zqsn:  -6886.00175636886
  
 Finished writing ./history/iceh_inst.1994-10-05-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-05-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-05-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-05-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-05-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-05-82800.nc
  
istep1:     30864    idate:  19941006    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.36458554646293167E+06   1.60753112892865781E+07
total ice extent(km^2) =    6.97764719835082255E+06   1.87035041103392541E+07
total ice volume (m^3) =    7.94422203408799902E+12   1.79090279312066953E+13
total snw volume (m^3) =    5.76685388852921875E+11   4.52140615994931445E+12
tot kinetic energy (J) =    4.42442190769961406E+13   1.14619656543202812E+14
rms ice speed    (m/s) =        0.10880104905818692       0.11312028079451990
average albedo         =        0.89577717366473764       0.92355081684739571
max ice volume     (m) =        8.52274574079185498       8.00410053283357570
max ice speed    (m/s) =        1.18508991970257749       0.79041832808349011
max strength    (kN/m) =      195.35642011437070664     206.97933205370765108
  
 Finished writing ./history/iceh_inst.1994-10-06-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-06-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-06-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727059
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.006166268700218E-006
  (zap_snow_temperature)zqsn:  -6886.00136866449
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   104.323863412049
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.522169496123086E-003
  (zap_snow_temperature)zqsn:  -37717001.4058941
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   105.116140394211
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.896202205042989E-003
  (zap_snow_temperature)zqsn:  -37166384.7488311
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583668719
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.527162752051743E-007
  (zap_snow_temperature)zqsn:  -6886.04191365268
  
 Finished writing ./history/iceh_inst.1994-10-06-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727064
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.795773036042986E-007
  (zap_snow_temperature)zqsn:  -6886.00136498678
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   106.137428003370
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.278480397176175E-003
  (zap_snow_temperature)zqsn:  -36456610.2862181
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   103.257681076854
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.646193024070364E-003
  (zap_snow_temperature)zqsn:  -38457976.8052079
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583678349
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.137110168873177E-007
  (zap_snow_temperature)zqsn:  -6886.03522074263
  
 Finished writing ./history/iceh_inst.1994-10-06-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583724451
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.990373746246959E-007
  (zap_snow_temperature)zqsn:  -6886.00318129584
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   115.392862705348
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.098784373864142E-003
  (zap_snow_temperature)zqsn:  -30024268.2770374
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   117.960589773235
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.325505686709459E-003
  (zap_snow_temperature)zqsn:  -28239749.3193971
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583696362
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.810543816762094E-007
  (zap_snow_temperature)zqsn:  -6886.02270206528
  
 Finished writing ./history/iceh_inst.1994-10-06-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727067
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.951265784486085E-007
  (zap_snow_temperature)zqsn:  -6886.00136328733
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   100.772763939649
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.338765610909445E-003
  (zap_snow_temperature)zqsn:  -40184944.5172230
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   103.821015509162
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.639262929712573E-003
  (zap_snow_temperature)zqsn:  -38066470.6414423
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583675554
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.141774970171272E-007
  (zap_snow_temperature)zqsn:  -6886.03716324804
  
 Finished writing ./history/iceh_inst.1994-10-06-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727062
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.778493787282130E-007
  (zap_snow_temperature)zqsn:  -6886.00136631578
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727059
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.495827108956155E-007
  (zap_snow_temperature)zqsn:  -6886.00136837754
  
 Finished writing ./history/iceh_inst.1994-10-06-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727057
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.031471119198914E-006
  (zap_snow_temperature)zqsn:  -6886.00136996142
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727055
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.123195162266291E-006
  (zap_snow_temperature)zqsn:  -6886.00137146505
  
 Finished writing ./history/iceh_inst.1994-10-06-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727053
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.156449744338877E-006
  (zap_snow_temperature)zqsn:  -6886.00137240159
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727052
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.185921797355041E-006
  (zap_snow_temperature)zqsn:  -6886.00137331020
  
 Finished writing ./history/iceh_inst.1994-10-06-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727050
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.279655810245050E-006
  (zap_snow_temperature)zqsn:  -6886.00137467648
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727048
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.396823222005048E-006
  (zap_snow_temperature)zqsn:  -6886.00137611900
  
 Finished writing ./history/iceh_inst.1994-10-06-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727049
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.366542483682270E-006
  (zap_snow_temperature)zqsn:  -6886.00137526305
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727051
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.340322038585822E-006
  (zap_snow_temperature)zqsn:  -6886.00137431282
  
 Finished writing ./history/iceh_inst.1994-10-06-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727052
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.278562311835452E-006
  (zap_snow_temperature)zqsn:  -6886.00137368574
  
istep1:     30888    idate:  19941006    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   94.7717095489216
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.089191715595458E-003
  (zap_snow_temperature)zqsn:  -44355557.2976905
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   92.7988316624301
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.645978631210508E-003
  (zap_snow_temperature)zqsn:  -45726667.9712444
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583615530
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.223982647042283E-006
  (zap_snow_temperature)zqsn:  -6886.07887862984
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.42318277996303514E+06   1.60383400606115535E+07
total ice extent(km^2) =    7.02022622313623782E+06   1.86799619205697663E+07
total ice volume (m^3) =    7.96017309692598633E+12   1.78836182274538398E+13
total snw volume (m^3) =    5.88126833700540039E+11   4.51271896064444824E+12
tot kinetic energy (J) =    5.56097325221678828E+13   1.03789214200573266E+14
rms ice speed    (m/s) =        0.12182776852322258       0.10772201003224888
average albedo         =        0.97686148465635447       0.89809872289535253
max ice volume     (m) =        8.55735540829411612       7.98453621487057497
max ice speed    (m/s) =        1.36729208441610561       0.79197796044729707
max strength    (kN/m) =      195.31129236062290033     205.35807562907049828
  
 Finished writing ./history/iceh_inst.1994-10-06-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583701112
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.205308962017214E-006
  (zap_snow_temperature)zqsn:  -6886.01940122086
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   116.000176936768
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.073508708591829E-003
  (zap_snow_temperature)zqsn:  -29602197.0324846
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583683298
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.185280910042199E-006
  (zap_snow_temperature)zqsn:  -6886.03178187666
  
 Finished writing ./history/iceh_inst.1994-10-06-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   86.9789582466562
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.067153979924340E-003
  (zap_snow_temperature)zqsn:  -49771363.5977389
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583688185
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.175979153427245E-006
  (zap_snow_temperature)zqsn:  -6886.02838508379
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.6930081980056
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.599422308832208E-003
  (zap_snow_temperature)zqsn:  -56919893.1625501
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583544963
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.168856182938515E-006
  (zap_snow_temperature)zqsn:  -6886.12792178628
  
 Finished writing ./history/iceh_inst.1994-10-06-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   77.7314638815335
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.086217831662871E-003
  (zap_snow_temperature)zqsn:  -56198187.2316119
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.0318956635380
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.554545039017779E-003
  (zap_snow_temperature)zqsn:  -82398633.1517544
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583557030
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.176161026062279E-006
  (zap_snow_temperature)zqsn:  -6886.11953519099
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   78.8686553995865
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.616228816748489E-003
  (zap_snow_temperature)zqsn:  -55407861.8703954
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583568720
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.175176074806100E-006
  (zap_snow_temperature)zqsn:  -6886.11141129613
  
 Finished writing ./history/iceh_inst.1994-10-06-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   80.8429989318420
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.071968831014737E-003
  (zap_snow_temperature)zqsn:  -54035732.6023484
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.4418810580118
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.314853950908408E-003
  (zap_snow_temperature)zqsn:  -91843421.5023029
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583592720
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.168111982374979E-006
  (zap_snow_temperature)zqsn:  -6886.09473167480
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   81.7854991077519
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.581333246424666E-003
  (zap_snow_temperature)zqsn:  -53380713.8300946
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583574724
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.160609633089547E-006
  (zap_snow_temperature)zqsn:  -6886.10723839333
  
 Finished writing ./history/iceh_inst.1994-10-06-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   83.7444223061029
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.026595631363729E-003
  (zap_snow_temperature)zqsn:  -52019301.3857046
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   41.1140698130974
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.506261072551652E-003
  (zap_snow_temperature)zqsn:  -81646543.7612936
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583354754
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.145728841546481E-006
  (zap_snow_temperature)zqsn:  -6886.26011284943
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   78.3059233503443
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.524755798809500E-003
  (zap_snow_temperature)zqsn:  -55798949.3899777
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584581262526
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.134495691824626E-006
  (zap_snow_temperature)zqsn:  -6887.71416950014
  
 Finished writing ./history/iceh_inst.1994-10-06-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   79.6868561393603
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.000569288728493E-003
  (zap_snow_temperature)zqsn:  -54839228.7202674
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.562932514569
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.997566244199806E-006
  (zap_snow_temperature)zqsn:  -21933.1610249993
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584579258524
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.127950929889598E-006
  (zap_snow_temperature)zqsn:  -6889.10691091361
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.5138271867156
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.021245715040488E-003
  (zap_snow_temperature)zqsn:  -91793420.3817764
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   42.9257076956551
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.527292776061124E-003
  (zap_snow_temperature)zqsn:  -80387491.6656736
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.562025775727
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.039152648641948E-006
  (zap_snow_temperature)zqsn:  -22563.3263851316
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584576105656
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.119637515609256E-006
  (zap_snow_temperature)zqsn:  -6891.29809133399
  
 Finished writing ./history/iceh_inst.1994-10-06-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   75.3736746972964
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.983892203565652E-003
  (zap_snow_temperature)zqsn:  -57836803.5588729
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561085015293
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.101948553907224E-006
  (zap_snow_temperature)zqsn:  -23217.1360714358
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584573433845
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.121925035406485E-006
  (zap_snow_temperature)zqsn:  -6893.15494615946
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560141146171
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.159004262557199E-006
  (zap_snow_temperature)zqsn:  -23873.1062341636
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584570995218
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.120996655347575E-006
  (zap_snow_temperature)zqsn:  -6894.84974317253
  
 Finished writing ./history/iceh_inst.1994-10-06-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.5253885564074
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.975741251468202E-003
  (zap_snow_temperature)zqsn:  -58426345.4610680
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   32.6397435933281
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.232963408277588E-003
  (zap_snow_temperature)zqsn:  -87536030.9975088
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   37.6092266040075
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.059389513836433E-003
  (zap_snow_temperature)zqsn:  -84082339.6947469
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.559277604701
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.209139466066946E-006
  (zap_snow_temperature)zqsn:  -24473.2502849047
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584569014089
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.119129404049310E-006
  (zap_snow_temperature)zqsn:  -6896.22658833169
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.558400576328
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.258524295336495E-006
  (zap_snow_temperature)zqsn:  -25082.7674638704
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584567483185
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.116522306675429E-006
  (zap_snow_temperature)zqsn:  -6897.29053634078
  
 Finished writing ./history/iceh_inst.1994-10-06-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.0203556064918
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.956322210019905E-003
  (zap_snow_temperature)zqsn:  -58777333.2606004
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.557641754361
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.290874384145886E-006
  (zap_snow_temperature)zqsn:  -25610.1335543803
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584566235985
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.109338666396708E-006
  (zap_snow_temperature)zqsn:  -6898.15731506006
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   31.6144644614006
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.907778702366853E-003
  (zap_snow_temperature)zqsn:  -88248579.4886158
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   36.6384614353476
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.887341557914941E-003
  (zap_snow_temperature)zqsn:  -84757002.0716621
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.556971933799
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.315418523046733E-006
  (zap_snow_temperature)zqsn:  -26075.6454481726
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584565415651
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.101303097608130E-006
  (zap_snow_temperature)zqsn:  -6898.72743088384
  
 Finished writing ./history/iceh_inst.1994-10-06-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   73.9884627014680
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.951945138633786E-003
  (zap_snow_temperature)zqsn:  -58799498.1917337
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.556104971589
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.381178169490367E-006
  (zap_snow_temperature)zqsn:  -26678.1668447253
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584564338798
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.107127887574255E-006
  (zap_snow_temperature)zqsn:  -6899.47582188862
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.555184866000
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.454219677318632E-006
  (zap_snow_temperature)zqsn:  -27317.6218269943
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584563165072
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.114515855005500E-006
  (zap_snow_temperature)zqsn:  -6900.29153823004
  
 Finished writing ./history/iceh_inst.1994-10-06-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   72.8294420789619
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.993320223826562E-003
  (zap_snow_temperature)zqsn:  -59604994.3439630
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.4679550096711
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.911211384785453E-003
  (zap_snow_temperature)zqsn:  -89045380.6273788
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   35.3161347078159
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.898870045540744E-003
  (zap_snow_temperature)zqsn:  -85675992.7007621
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554520076004
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.537574442879927E-006
  (zap_snow_temperature)zqsn:  -27779.6375787601
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584562661171
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.133265733349675E-006
  (zap_snow_temperature)zqsn:  -6900.64173963847
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554306998408
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.594407004664353E-006
  (zap_snow_temperature)zqsn:  -27927.7222466194
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584563394770
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.152419735705127E-006
  (zap_snow_temperature)zqsn:  -6900.13190275729
  
 Finished writing ./history/iceh_inst.1994-10-06-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   77.1854290966354
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.018797916799656E-003
  (zap_snow_temperature)zqsn:  -56577670.4864203
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554176668356
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.576650396179277E-006
  (zap_snow_temperature)zqsn:  -28018.2990262715
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584564019445
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.140761501940892E-006
  (zap_snow_temperature)zqsn:  -6899.69776622034
  
istep1:     30912    idate:  19941007    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   33.9435922581415
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.573781759041397E-003
  (zap_snow_temperature)zqsn:  -86629882.2524368
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   38.4016299248080
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.193235569997161E-003
  (zap_snow_temperature)zqsn:  -83531635.2348570
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.553762649433
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.585480770955407E-006
  (zap_snow_temperature)zqsn:  -28306.0338971335
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584564142642
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.133023920786167E-006
  (zap_snow_temperature)zqsn:  -6899.61214691084
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.45742262137792725E+06   1.60006327286311593E+07
total ice extent(km^2) =    7.04269865460054483E+06   1.86592806551702172E+07
total ice volume (m^3) =    7.97374017774599023E+12   1.78678100127717734E+13
total snw volume (m^3) =    5.99663879853547852E+11   4.51072486092225977E+12
tot kinetic energy (J) =    6.98065424124057500E+13   1.22084788287455562E+14
rms ice speed    (m/s) =        0.13634795258366850       0.11688079248750737
average albedo         =        0.89508305509972486       0.92473426990846697
max ice volume     (m) =        8.76878501323673731       7.96061082397832109
max ice speed    (m/s) =        1.27821254416715546       0.77180711613811803
max strength    (kN/m) =      205.93696260698939682     203.73077331773259857
  
 Finished writing ./history/iceh_inst.1994-10-07-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   73.4926434618831
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.011261447873009E-003
  (zap_snow_temperature)zqsn:  -59144082.6468604
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.553239031817
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.638996653585514E-006
  (zap_snow_temperature)zqsn:  -28669.9376678238
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584564200397
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.141794029842737E-006
  (zap_snow_temperature)zqsn:  -6899.57200829578
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552956390583
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.662563963251799E-006
  (zap_snow_temperature)zqsn:  -28866.3676728044
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584564572499
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.144110900093702E-006
  (zap_snow_temperature)zqsn:  -6899.31340448998
  
 Finished writing ./history/iceh_inst.1994-10-07-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.6069969553955
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.987502510395615E-003
  (zap_snow_temperature)zqsn:  -56979669.2559393
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   35.9427568490964
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.858954755109802E-003
  (zap_snow_temperature)zqsn:  -85240502.8450150
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.0188575314755
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.294566746679664E-003
  (zap_snow_temperature)zqsn:  -82407694.3927752
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552757350348
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.627147902688424E-006
  (zap_snow_temperature)zqsn:  -29004.6966549794
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584565044406
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.123456627209922E-006
  (zap_snow_temperature)zqsn:  -6898.98543888733
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552477333087
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.607876578640379E-006
  (zap_snow_temperature)zqsn:  -29199.3030511717
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584565617113
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.107720893844271E-006
  (zap_snow_temperature)zqsn:  -6898.58741902650
  
 Finished writing ./history/iceh_inst.1994-10-07-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.4904992833034
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.960949293747662E-003
  (zap_snow_temperature)zqsn:  -58450592.8080898
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   60.0284329076150
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.530014641232630E-003
  (zap_snow_temperature)zqsn:  -68501439.6978657
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552079319579
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.640819871202223E-006
  (zap_snow_temperature)zqsn:  -29475.9144786877
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584565779989
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.111171898142139E-006
  (zap_snow_temperature)zqsn:  -6898.47422305711
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   35.4767152588454
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.681460672530518E-003
  (zap_snow_temperature)zqsn:  -85564392.4294076
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.551872811335
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.653563712993205E-006
  (zap_snow_temperature)zqsn:  -29619.4335786271
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584566366304
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.111059929003483E-006
  (zap_snow_temperature)zqsn:  -6898.06674597103
  
 Finished writing ./history/iceh_inst.1994-10-07-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   77.0150181280944
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.954212711016441E-003
  (zap_snow_temperature)zqsn:  -56696102.7013370
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.551740555585
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.645206771466690E-006
  (zap_snow_temperature)zqsn:  -29711.3486795590
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584566977201
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.104067470230862E-006
  (zap_snow_temperature)zqsn:  -6897.64218459262
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   43.7080971609645
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.492052400039942E-003
  (zap_snow_temperature)zqsn:  -79843746.6350729
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.551646059664
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.643790452913378E-006
  (zap_snow_temperature)zqsn:  -29777.0214545847
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584567619225
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.100972082667133E-006
  (zap_snow_temperature)zqsn:  -6897.19599070002
  
 Finished writing ./history/iceh_inst.1994-10-07-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   78.0528649415279
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.931083318866918E-003
  (zap_snow_temperature)zqsn:  -55974819.9229370
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.551633669364
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.618905687799309E-006
  (zap_snow_temperature)zqsn:  -29785.6324655778
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584568400355
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.090208155182596E-006
  (zap_snow_temperature)zqsn:  -6896.65312106602
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.987854631672
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.920737621617663E-005
  (zap_snow_temperature)zqsn:  -421600.788080364
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   33.7476496873656
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.153618477141057E-003
  (zap_snow_temperature)zqsn:  -86766058.4202747
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.551836230544
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.585890766248158E-006
  (zap_snow_temperature)zqsn:  -29644.8564967332
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584569352532
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.081471476957199E-006
  (zap_snow_temperature)zqsn:  -6895.99137702034
  
 Finished writing ./history/iceh_inst.1994-10-07-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.455175031584
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.569099910475774E-006
  (zap_snow_temperature)zqsn:  -96822.4565496743
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   53.9211723693405
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.922035466839352E-003
  (zap_snow_temperature)zqsn:  -72745863.6267557
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552020033171
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.514149064553042E-006
  (zap_snow_temperature)zqsn:  -29517.1173466314
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584570269136
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.055919282069282E-006
  (zap_snow_temperature)zqsn:  -6895.35435608794
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.327315248329
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.234263056762374E-005
  (zap_snow_temperature)zqsn:  -185682.448716335
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552207588513
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.454298754729209E-006
  (zap_snow_temperature)zqsn:  -29386.7701354220
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584571177432
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.035258850157791E-006
  (zap_snow_temperature)zqsn:  -6894.72310850693
  
 Finished writing ./history/iceh_inst.1994-10-07-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.198898767510
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.811025716612185E-005
  (zap_snow_temperature)zqsn:  -274929.334556147
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552242884729
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.432113954299943E-006
  (zap_snow_temperature)zqsn:  -29362.2399711882
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584571808414
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.026692536143766E-006
  (zap_snow_temperature)zqsn:  -6894.28458864945
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.172388469084
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.919674014032855E-005
  (zap_snow_temperature)zqsn:  -293353.461756155
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552510678357
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.401203161424246E-006
  (zap_snow_temperature)zqsn:  -29176.1287556788
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584572655121
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.020021157763302E-006
  (zap_snow_temperature)zqsn:  -6893.69614389306
  
 Finished writing ./history/iceh_inst.1994-10-07-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.160777828193
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.969312100970587E-005
  (zap_snow_temperature)zqsn:  -301422.624962270
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552677328450
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.388010646723051E-006
  (zap_snow_temperature)zqsn:  -29060.3102740787
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584573359522
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.018386554409680E-006
  (zap_snow_temperature)zqsn:  -6893.20659926540
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.465520371565
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.870709013685803E-006
  (zap_snow_temperature)zqsn:  -89632.6521696001
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.553014278604
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.370135060470417E-006
  (zap_snow_temperature)zqsn:  -28826.1366556729
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584574230317
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.018882927242859E-006
  (zap_snow_temperature)zqsn:  -6892.60141455716
  
 Finished writing ./history/iceh_inst.1994-10-07-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.471052367185
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.637874202882524E-006
  (zap_snow_temperature)zqsn:  -85788.0258536041
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.553437582879
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.353794315860155E-006
  (zap_snow_temperature)zqsn:  -28531.9486507090
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584575075710
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.022201544665759E-006
  (zap_snow_temperature)zqsn:  -6892.01388281092
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.476139662228
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.429606649676721E-006
  (zap_snow_temperature)zqsn:  -82252.4575447142
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.553863075582
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.339709474810014E-006
  (zap_snow_temperature)zqsn:  -28236.2397317602
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584575910921
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.026636708512400E-006
  (zap_snow_temperature)zqsn:  -6891.43342806673
  
 Finished writing ./history/iceh_inst.1994-10-07-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.481825575562
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.183528056025890E-006
  (zap_snow_temperature)zqsn:  -78300.8614956290
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554242974061
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.324378343771580E-006
  (zap_snow_temperature)zqsn:  -27972.2178867594
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584576596846
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.029462528074470E-006
  (zap_snow_temperature)zqsn:  -6890.95672402606
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.489004123557
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.867460053302003E-006
  (zap_snow_temperature)zqsn:  -73311.9142104834
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554685669405
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.305441232293525E-006
  (zap_snow_temperature)zqsn:  -27664.5534766988
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584577276268
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.032357329878542E-006
  (zap_snow_temperature)zqsn:  -6890.48453948573
  
 Finished writing ./history/iceh_inst.1994-10-07-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.460758741807
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.051373119399503E-006
  (zap_snow_temperature)zqsn:  -92941.8896190300
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.555727285065
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.202081124651034E-006
  (zap_snow_temperature)zqsn:  -26940.6514256670
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584578292984
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.012459078641468E-006
  (zap_snow_temperature)zqsn:  -6889.77794211817
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.414909266627
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.954623616615467E-006
  (zap_snow_temperature)zqsn:  -124806.357879296
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.556639683981
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.105512288620180E-006
  (zap_snow_temperature)zqsn:  -26306.5524270263
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584579128288
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.913043145375984E-007
  (zap_snow_temperature)zqsn:  -6889.19742210094
  
 Finished writing ./history/iceh_inst.1994-10-07-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.377297134370
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.236898826083572E-006
  (zap_snow_temperature)zqsn:  -150946.037555799
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   61.6447779230604
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.658592576522524E-003
  (zap_snow_temperature)zqsn:  -67378112.2390315
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.557452846761
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.978578406942257E-006
  (zap_snow_temperature)zqsn:  -25741.4205580801
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584579827730
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.519212766387533E-007
  (zap_snow_temperature)zqsn:  -6888.71132390177
  
istep1:     30936    idate:  19941007    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.348880608787
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.001369989156173E-005
  (zap_snow_temperature)zqsn:  -170694.954505116
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.558219507367
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.857886148618510E-006
  (zap_snow_temperature)zqsn:  -25208.6067700665
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584580495069
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.126814019220393E-007
  (zap_snow_temperature)zqsn:  -6888.24753662579
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.49949562777784560E+06   1.59672340524752084E+07
total ice extent(km^2) =    7.07475767372878734E+06   1.86345359236928262E+07
total ice volume (m^3) =    7.98699037192915332E+12   1.78472080169662109E+13
total snw volume (m^3) =    6.08302407991773682E+11   4.50208282762584375E+12
tot kinetic energy (J) =    8.33107075848960469E+13   1.45325496898232750E+14
rms ice speed    (m/s) =        0.14880504005323428       0.12759910004786540
average albedo         =        0.97742685955841546       0.89625374707759053
max ice volume     (m) =        8.59589638846883375       7.93730569536218145
max ice speed    (m/s) =        1.19318740093188014       0.82884160014606356
max strength    (kN/m) =      209.35963716169925419     202.04617067146236309
  
 Finished writing ./history/iceh_inst.1994-10-07-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.319991898037
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.074506976439237E-005
  (zap_snow_temperature)zqsn:  -190772.030702047
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.558845712431
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.753305598422849E-006
  (zap_snow_temperature)zqsn:  -24773.4067745197
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584580972010
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.763916321369943E-007
  (zap_snow_temperature)zqsn:  -6887.91607276334
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.272494053618
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.217134942172356E-005
  (zap_snow_temperature)zqsn:  -223782.082616881
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   53.6786197292987
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.541406585282968E-003
  (zap_snow_temperature)zqsn:  -72914432.8605320
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.4945455045675
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.275731876375480E-003
  (zap_snow_temperature)zqsn:  -58447780.7652357
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.559355853196
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.669352443506199E-006
  (zap_snow_temperature)zqsn:  -24418.8691458026
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584581348333
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.465077395656288E-007
  (zap_snow_temperature)zqsn:  -6887.65453545702
  
 Finished writing ./history/iceh_inst.1994-10-07-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.551151852431
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.573365796499954E-006
  (zap_snow_temperature)zqsn:  -30120.4855972826
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.559847116963
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.578064394693312E-006
  (zap_snow_temperature)zqsn:  -24077.4506531897
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584581753798
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.115280844982288E-007
  (zap_snow_temperature)zqsn:  -6887.37274521143
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488870612841
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.675541655819508E-006
  (zap_snow_temperature)zqsn:  -73404.7014876530
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560285006465
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.494177481869770E-006
  (zap_snow_temperature)zqsn:  -23773.1262067497
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584582033601
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.782009695477213E-007
  (zap_snow_temperature)zqsn:  -6887.17828773496
  
 Finished writing ./history/iceh_inst.1994-10-07-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.423674434835
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.688647026851185E-006
  (zap_snow_temperature)zqsn:  -118714.741278090
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   71.3439183131360
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.613864390070308E-003
  (zap_snow_temperature)zqsn:  -60637403.6507367
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560653178555
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.415106284147880E-006
  (zap_snow_temperature)zqsn:  -23517.2539681548
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584582259418
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.450191325962828E-007
  (zap_snow_temperature)zqsn:  -6887.02134980769
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.355224669405
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.637471481408665E-006
  (zap_snow_temperature)zqsn:  -166285.959257200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.9422664001814
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.853879789154536E-003
  (zap_snow_temperature)zqsn:  -63696463.6972020
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560981910807
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.343778471347140E-006
  (zap_snow_temperature)zqsn:  -23288.7916272325
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584582491540
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.143887887301263E-007
  (zap_snow_temperature)zqsn:  -6886.86002945221
  
 Finished writing ./history/iceh_inst.1994-10-07-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.566848349266
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.742151581161496E-007
  (zap_snow_temperature)zqsn:  -19211.7342272401
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   93.3951147736496
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.282147930949959E-003
  (zap_snow_temperature)zqsn:  -45312263.1346090
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561081792690
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.325590163312685E-006
  (zap_snow_temperature)zqsn:  -23219.3757161492
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584582583477
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.068192043408993E-007
  (zap_snow_temperature)zqsn:  -6886.79613533555
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.477939652007
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.645856576917495E-006
  (zap_snow_temperature)zqsn:  -81001.5006479695
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561192570089
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.307571737904887E-006
  (zap_snow_temperature)zqsn:  -23142.3876392236
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584582646292
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.995260922792461E-007
  (zap_snow_temperature)zqsn:  -6886.75248006982
  
 Finished writing ./history/iceh_inst.1994-10-07-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.374462509875
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.010711573591719E-006
  (zap_snow_temperature)zqsn:  -152916.044887327
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   91.4234034795458
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.356301283278774E-003
  (zap_snow_temperature)zqsn:  -46682563.0497853
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561225038730
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.331460028709367E-006
  (zap_snow_temperature)zqsn:  -23119.8225834442
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584582628599
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.130022237196775E-007
  (zap_snow_temperature)zqsn:  -6886.76477630849
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.267508279564
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.060862704697162E-005
  (zap_snow_temperature)zqsn:  -227247.095868304
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   56.8697609465383
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.531035359949239E-003
  (zap_snow_temperature)zqsn:  -70696653.5373748
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561231013854
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.356423539076183E-006
  (zap_snow_temperature)zqsn:  -23115.6699915507
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584582643360
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.264996727556147E-007
  (zap_snow_temperature)zqsn:  -6886.75451790959
  
 Finished writing ./history/iceh_inst.1994-10-07-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567040222723
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.218096646625583E-007
  (zap_snow_temperature)zqsn:  -19078.3860121220
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561794615508
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.377502415006992E-006
  (zap_snow_temperature)zqsn:  -22723.9781143361
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584582857923
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.504878239382146E-007
  (zap_snow_temperature)zqsn:  -6886.60540071538
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.512060279923341E-007
  (zap_snow_temperature)zqsn:  -19076.4118815362
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698644767
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.338812603722673E-006
  (zap_snow_temperature)zqsn:  -21400.7158599904
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583474144
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.744527270522963E-007
  (zap_snow_temperature)zqsn:  -6886.17713933436
  
 Finished writing ./history/iceh_inst.1994-10-07-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.851039993784225E-007
  (zap_snow_temperature)zqsn:  -19076.4118815362
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645287
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.386523622874173E-006
  (zap_snow_temperature)zqsn:  -21400.7154981640
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727044
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.020313003055587E-007
  (zap_snow_temperature)zqsn:  -6886.00137895853
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.020373140158728E-006
  (zap_snow_temperature)zqsn:  -19076.4118815512
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645287
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.436164571308594E-006
  (zap_snow_temperature)zqsn:  -21400.7154982874
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727042
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.307459893082697E-007
  (zap_snow_temperature)zqsn:  -6886.00138067897
  
 Finished writing ./history/iceh_inst.1994-10-07-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.057069629357331E-006
  (zap_snow_temperature)zqsn:  -19076.4118815809
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645288
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.487814497820231E-006
  (zap_snow_temperature)zqsn:  -21400.7154980047
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727047
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.606227664461888E-007
  (zap_snow_temperature)zqsn:  -6886.00137694975
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.096627713656119E-006
  (zap_snow_temperature)zqsn:  -19076.4118815511
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645287
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.543492089608043E-006
  (zap_snow_temperature)zqsn:  -21400.7154981154
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727045
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.928293374536319E-007
  (zap_snow_temperature)zqsn:  -6886.00137839522
  
 Finished writing ./history/iceh_inst.1994-10-07-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.136692787883415E-006
  (zap_snow_temperature)zqsn:  -19076.4118815809
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645287
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.599883264438736E-006
  (zap_snow_temperature)zqsn:  -21400.7154982499
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727043
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.254486788876685E-007
  (zap_snow_temperature)zqsn:  -6886.00137982062
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.179335113695741E-006
  (zap_snow_temperature)zqsn:  -19076.4118815511
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645287
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.659901894042755E-006
  (zap_snow_temperature)zqsn:  -21400.7154983323
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727041
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.601663129434045E-007
  (zap_snow_temperature)zqsn:  -6886.00138125852
  
 Finished writing ./history/iceh_inst.1994-10-07-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.189202197564899E-006
  (zap_snow_temperature)zqsn:  -19076.4118815511
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645287
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.673789711851633E-006
  (zap_snow_temperature)zqsn:  -21400.7154983677
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727040
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.681996882702978E-007
  (zap_snow_temperature)zqsn:  -6886.00138185344
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.198803601519569E-006
  (zap_snow_temperature)zqsn:  -19076.4118815511
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645287
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.687303587945029E-006
  (zap_snow_temperature)zqsn:  -21400.7154983806
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727039
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.760167579058081E-007
  (zap_snow_temperature)zqsn:  -6886.00138248097
  
 Finished writing ./history/iceh_inst.1994-10-07-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.252397242807192E-006
  (zap_snow_temperature)zqsn:  -19076.4118815213
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645287
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.762736080062424E-006
  (zap_snow_temperature)zqsn:  -21400.7154985324
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727037
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.019650504203435E-006
  (zap_snow_temperature)zqsn:  -6886.00138411367
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.310683623563882E-006
  (zap_snow_temperature)zqsn:  -19076.4118815511
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645287
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.844773554113970E-006
  (zap_snow_temperature)zqsn:  -21400.7154986409
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727034
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.067104886660064E-006
  (zap_snow_temperature)zqsn:  -6886.00138580958
  
 Finished writing ./history/iceh_inst.1994-10-07-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.360850321544246E-006
  (zap_snow_temperature)zqsn:  -19076.4118815511
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645287
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.915382659201376E-006
  (zap_snow_temperature)zqsn:  -21400.7154987632
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727032
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.107948556183361E-006
  (zap_snow_temperature)zqsn:  -6886.00138726884
  
istep1:     30960    idate:  19941008    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.414549484149443E-006
  (zap_snow_temperature)zqsn:  -19076.4118815362
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645286
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.990963671468320E-006
  (zap_snow_temperature)zqsn:  -21400.7154988557
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727030
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.151668213635002E-006
  (zap_snow_temperature)zqsn:  -6886.00138871868
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.53759701550053060E+06   1.59453218160747346E+07
total ice extent(km^2) =    7.10384895851634722E+06   1.86133097036473379E+07
total ice volume (m^3) =    8.00193716564773047E+12   1.78220254883551133E+13
total snw volume (m^3) =    6.15635820869594116E+11   4.50068890835126953E+12
tot kinetic energy (J) =    8.71327814057407812E+13   1.58685176702201312E+14
rms ice speed    (m/s) =        0.15201734852642490       0.13342326498587359
average albedo         =        0.89711792900527532       0.92527962002370168
max ice volume     (m) =        8.88604951811131194       7.92026291922326653
max ice speed    (m/s) =        1.29755290275757162       0.84855359416948706
max strength    (kN/m) =      199.26129722250348664     200.43199639595493977
  
 Finished writing ./history/iceh_inst.1994-10-08-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.393418583263648E-006
  (zap_snow_temperature)zqsn:  -19076.4118815064
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645286
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.961222148465951E-006
  (zap_snow_temperature)zqsn:  -21400.7154989339
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727029
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.134464300311129E-006
  (zap_snow_temperature)zqsn:  -6886.00138972455
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.452785189816557E-006
  (zap_snow_temperature)zqsn:  -19076.4118814915
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645286
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.044780029092339E-006
  (zap_snow_temperature)zqsn:  -21400.7154990066
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727027
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.182798158275481E-006
  (zap_snow_temperature)zqsn:  -6886.00139048179
  
 Finished writing ./history/iceh_inst.1994-10-08-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.567043063280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.544770713039285E-006
  (zap_snow_temperature)zqsn:  -19076.4118815362
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645286
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.174248695306001E-006
  (zap_snow_temperature)zqsn:  -21400.7154990884
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727026
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.257689001354128E-006
  (zap_snow_temperature)zqsn:  -6886.00139174961
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645286
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.321027842633010E-006
  (zap_snow_temperature)zqsn:  -21400.7154992049
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727024
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.342593051209119E-006
  (zap_snow_temperature)zqsn:  -6886.00139309163
  
 Finished writing ./history/iceh_inst.1994-10-08-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645286
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.575472622568562E-006
  (zap_snow_temperature)zqsn:  -21400.7154993855
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727021
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.489776031066694E-006
  (zap_snow_temperature)zqsn:  -6886.00139523716
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645285
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.890744017744957E-006
  (zap_snow_temperature)zqsn:  -21400.7154995498
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727017
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.672144022381207E-006
  (zap_snow_temperature)zqsn:  -6886.00139760223
  
 Finished writing ./history/iceh_inst.1994-10-08-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645285
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.435997627343922E-006
  (zap_snow_temperature)zqsn:  -21400.7154998124
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727012
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.987544680597121E-006
  (zap_snow_temperature)zqsn:  -6886.00140094049
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.563698645285
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.209507721478655E-006
  (zap_snow_temperature)zqsn:  -21400.7155001125
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727007
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.434979761477565E-006
  (zap_snow_temperature)zqsn:  -6886.00140480242
  
 Finished writing ./history/iceh_inst.1994-10-08-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.584583727000
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.184666454184968E-006
  (zap_snow_temperature)zqsn:  -6886.00140933731
  
 Finished writing ./history/iceh_inst.1994-10-08-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-39600.nc
  
istep1:     30984    idate:  19941008    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.58092328048691992E+06   1.59221810889329370E+07
total ice extent(km^2) =    7.12782065402080677E+06   1.85956411698100269E+07
total ice volume (m^3) =    8.01937988579325977E+12   1.78013792193265078E+13
total snw volume (m^3) =    6.23962337358689209E+11   4.50437699635022559E+12
tot kinetic energy (J) =    5.99290480881472656E+13   1.42522837158675687E+14
rms ice speed    (m/s) =        0.12591631699183278       0.12650902200427203
average albedo         =        0.97658673483201686       0.89790402531142965
max ice volume     (m) =        9.30517647735089604       7.90228460250368947
max ice speed    (m/s) =        1.03715719945399387       0.87468766535661790
max strength    (kN/m) =      204.80721808878638512     198.97823393790073965
  
 Finished writing ./history/iceh_inst.1994-10-08-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-08-82800.nc
  
istep1:     31008    idate:  19941009    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.61367755866782181E+06   1.58881377654874306E+07
total ice extent(km^2) =    7.15436941319872160E+06   1.85756240619066544E+07
total ice volume (m^3) =    8.03694321947236035E+12   1.77867731341324883E+13
total snw volume (m^3) =    6.32351597669950317E+11   4.50479760263153711E+12
tot kinetic energy (J) =    4.23947371630493750E+13   1.34271469790282859E+14
rms ice speed    (m/s) =        0.10577373167877792       0.12283802015782641
average albedo         =        0.90047364215324477       0.92367630394998579
max ice volume     (m) =        9.78070689661619141       7.87315192631409744
max ice speed    (m/s) =        0.99576021265021852       0.76852081121571436
max strength    (kN/m) =      235.43003485267195174     197.24788422876284244
  
 Finished writing ./history/iceh_inst.1994-10-09-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-09-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-09-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.90855221775609
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.895503794583399E-004
  (zap_snow_temperature)zqsn:  -108198614.379704
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.515149533931790
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.334354969805737E-004
  (zap_snow_temperature)zqsn:  -109861981.376908
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.614112566713611
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.819527244817622E-004
  (zap_snow_temperature)zqsn:  -109793204.048385
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.9880647868101
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.244901104479547E-004
  (zap_snow_temperature)zqsn:  -102583514.734463
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.328587977451
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.279722563414425E-005
  (zap_snow_temperature)zqsn:  -184797.927430760
  
 Finished writing ./history/iceh_inst.1994-10-09-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.9284632953488
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.138354011791805E-003
  (zap_snow_temperature)zqsn:  -81775536.5789985
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.61807854175236
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.445568692272695E-003
  (zap_snow_temperature)zqsn:  -104230607.775053
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.6341434861347
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.425064710057120E-003
  (zap_snow_temperature)zqsn:  -102134502.960006
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   97.7510180722309
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.604158368542291E-003
  (zap_snow_temperature)zqsn:  -42284997.4601609
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   153.612219733312
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.023549182508262E-004
  (zap_snow_temperature)zqsn:  -3462579.52974310
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   36.4732807981200
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.209155498976945E-003
  (zap_snow_temperature)zqsn:  -84871799.3109226
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.88413764691963
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.330128965938010E-003
  (zap_snow_temperature)zqsn:  -104740682.018144
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.7222259865758
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.356395785426558E-003
  (zap_snow_temperature)zqsn:  -102768267.383850
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   93.2812462865476
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.803668187916831E-003
  (zap_snow_temperature)zqsn:  -45391399.4557752
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.535740300913
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.235870104612644E-003
  (zap_snow_temperature)zqsn:  -6990631.20567147
  
 Finished writing ./history/iceh_inst.1994-10-09-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.035722700510
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.162221670151978E-004
  (zap_snow_temperature)zqsn:  -1083313.43759950
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.461257246278
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.801838337609259E-005
  (zap_snow_temperature)zqsn:  -92595.4389816298
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.732259003350
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.425517346303530E-004
  (zap_snow_temperature)zqsn:  -1294214.63785207
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.516608319708
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.083849510447008E-005
  (zap_snow_temperature)zqsn:  -54127.5499690829
  
 Finished writing ./history/iceh_inst.1994-10-09-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.266859137640
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.844838580643586E-004
  (zap_snow_temperature)zqsn:  -1617658.23652273
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.565324345596
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.216515531322804E-006
  (zap_snow_temperature)zqsn:  -20270.8862974978
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.703891901306
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.390078667974243E-004
  (zap_snow_temperature)zqsn:  -2008909.20643030
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580057485106
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.184949221395905E-006
  (zap_snow_temperature)zqsn:  -10031.6490007462
  
 Finished writing ./history/iceh_inst.1994-10-09-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.400952803519
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.790032034281337E-004
  (zap_snow_temperature)zqsn:  -2219445.82061046
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580326279299
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.270058614711355E-006
  (zap_snow_temperature)zqsn:  -9844.84241243715
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.421753075959
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.839350506871291E-004
  (zap_snow_temperature)zqsn:  -2204990.04726999
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580468184675
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.301730926754453E-006
  (zap_snow_temperature)zqsn:  -9746.22101478696
  
 Finished writing ./history/iceh_inst.1994-10-09-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.399699844913
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.044980864919175E-004
  (zap_snow_temperature)zqsn:  -2220316.60178254
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580468184504
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.451734697007293E-006
  (zap_snow_temperature)zqsn:  -9746.22113364564
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.339504579935
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.299020479122957E-004
  (zap_snow_temperature)zqsn:  -2262151.10703707
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580468183539
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.608167634884992E-006
  (zap_snow_temperature)zqsn:  -9746.22180402790
  
 Finished writing ./history/iceh_inst.1994-10-09-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.644271827098
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.037219427342842E-004
  (zap_snow_temperature)zqsn:  -2050343.96560365
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580468184667
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.644053783494913E-006
  (zap_snow_temperature)zqsn:  -9746.22101991842
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   104.029963888067
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.020425126336449E-003
  (zap_snow_temperature)zqsn:  -37921255.6970711
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.837533663857
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.873821818524597E-004
  (zap_snow_temperature)zqsn:  -1916030.85429234
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580468177296
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.673855248699073E-006
  (zap_snow_temperature)zqsn:  -9746.22614316898
  
 Finished writing ./history/iceh_inst.1994-10-09-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.397142876562
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.152646209978378E-004
  (zap_snow_temperature)zqsn:  -1527113.64364674
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580468180690
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.503921997901683E-006
  (zap_snow_temperature)zqsn:  -9746.22378429534
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   85.9543015937817
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.914173927127219E-003
  (zap_snow_temperature)zqsn:  -50483479.4783536
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.836667519491
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.617458695850598E-004
  (zap_snow_temperature)zqsn:  -1221652.80730436
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580468168644
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.345204729305572E-006
  (zap_snow_temperature)zqsn:  -9746.23215544993
  
 Finished writing ./history/iceh_inst.1994-10-09-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.073895656074
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.315073560123422E-004
  (zap_snow_temperature)zqsn:  -1056783.99694173
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580468175906
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.200911563458509E-006
  (zap_snow_temperature)zqsn:  -9746.22710863027
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   87.9744380544875
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.562209871262943E-003
  (zap_snow_temperature)zqsn:  -49079525.0408923
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.269795428753
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.079994589571518E-004
  (zap_snow_temperature)zqsn:  -920637.572925327
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580468168899
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.072190380048750E-006
  (zap_snow_temperature)zqsn:  -9746.23197826545
  
 Finished writing ./history/iceh_inst.1994-10-09-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.288036400998
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.973311537901596E-004
  (zap_snow_temperature)zqsn:  -4382860.46203412
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.466817326766
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.234225470153256E-005
  (zap_snow_temperature)zqsn:  -783711.294243909
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580464090904
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.079334417766920E-006
  (zap_snow_temperature)zqsn:  -9749.06610380143
  
istep1:     31032    idate:  19941009    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.718581168185
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.715408095281293E-004
  (zap_snow_temperature)zqsn:  -4083640.45973468
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   41.2090485575273
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.552764569723351E-003
  (zap_snow_temperature)zqsn:  -81580535.4334897
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.639199519736
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.837233231479408E-005
  (zap_snow_temperature)zqsn:  -663909.117774159
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.580459804180
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.081574013734589E-006
  (zap_snow_temperature)zqsn:  -9752.04529120471
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.65224305508276168E+06   1.58504506599654481E+07
total ice extent(km^2) =    7.18052086365878768E+06   1.85498969135276414E+07
total ice volume (m^3) =    8.05478658048968945E+12   1.77716800075317969E+13
total snw volume (m^3) =    6.38858937365447754E+11   4.49861343007970313E+12
tot kinetic energy (J) =    3.58423693028748516E+13   1.54271886877134937E+14
rms ice speed    (m/s) =        0.09713829947818479       0.13172802782995183
average albedo         =        0.97599563635124265       0.89747056759489230
max ice volume     (m) =        9.80032027123517047       7.84523719268877517
max ice speed    (m/s) =        0.80221163401454965       0.78726568971645783
max strength    (kN/m) =      236.44656312379603946     195.52126212587563714
  
 Finished writing ./history/iceh_inst.1994-10-09-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   130.882944980206
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.565373712273206E-003
  (zap_snow_temperature)zqsn:  -19258970.8976566
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.415427536874
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.195689210900721E-004
  (zap_snow_temperature)zqsn:  -7074246.17042332
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.590012814661
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.060707941072597E-004
  (zap_snow_temperature)zqsn:  -1393072.89406674
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   108.952090416805
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.428346168189040E-003
  (zap_snow_temperature)zqsn:  -34500476.2021287
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   37.7962540599814
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.927417353596677E-003
  (zap_snow_temperature)zqsn:  -83952359.3533941
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   136.878967523246
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.677406077465804E-003
  (zap_snow_temperature)zqsn:  -15091855.1506943
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   153.674941809805
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.668549810380494E-004
  (zap_snow_temperature)zqsn:  -3418988.94102161
  
 Finished writing ./history/iceh_inst.1994-10-09-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   104.277506321999
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.917960685574814E-003
  (zap_snow_temperature)zqsn:  -37749218.6563372
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.8025796705153
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.885974810206334E-003
  (zap_snow_temperature)zqsn:  -102712423.180585
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   133.884794722408
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.142206577660679E-003
  (zap_snow_temperature)zqsn:  -17172745.3638209
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.600454449847
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.064610237829866E-003
  (zap_snow_temperature)zqsn:  -4165736.16644500
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   104.836599625304
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.221504629660905E-003
  (zap_snow_temperature)zqsn:  -37360659.9924063
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   28.9232845518144
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.516100444814156E-003
  (zap_snow_temperature)zqsn:  -90118895.7021801
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   133.708104989483
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.390850294019200E-003
  (zap_snow_temperature)zqsn:  -17295541.1944093
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.295938311056
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.238853681054455E-003
  (zap_snow_temperature)zqsn:  -4377368.79258242
  
 Finished writing ./history/iceh_inst.1994-10-09-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   129.830026953826
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.146973954135778E-003
  (zap_snow_temperature)zqsn:  -19990727.8676297
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.861896468567
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.766956058568088E-003
  (zap_snow_temperature)zqsn:  -5373999.19227558
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   46.1137559162478
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.130474868272877E-003
  (zap_snow_temperature)zqsn:  -78171861.9133261
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.49038909938107
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.757614881656149E-003
  (zap_snow_temperature)zqsn:  -105014329.383712
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   125.851218249958
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.124943713851687E-003
  (zap_snow_temperature)zqsn:  -22755920.3406441
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.329601900086
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.489361203954525E-003
  (zap_snow_temperature)zqsn:  -6438913.27147827
  
 Finished writing ./history/iceh_inst.1994-10-09-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.5902728186830
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.822866907095999E-003
  (zap_snow_temperature)zqsn:  -101470012.196472
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   118.139216733561
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.203442838974478E-003
  (zap_snow_temperature)zqsn:  -28115607.1545095
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.443662133921
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.151441517017094E-003
  (zap_snow_temperature)zqsn:  -8444583.69016738
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   33.4695146975484
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.792768941840139E-003
  (zap_snow_temperature)zqsn:  -86959356.6754978
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   103.015405545985
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.955250835005943E-003
  (zap_snow_temperature)zqsn:  -38626353.4536513
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   140.162634891144
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.074050027904130E-003
  (zap_snow_temperature)zqsn:  -12809772.0033529
  
 Finished writing ./history/iceh_inst.1994-10-09-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.61532006199960
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.731328040312546E-003
  (zap_snow_temperature)zqsn:  -108402404.863312
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   131.032645550472
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.794509977904038E-002
  (zap_snow_temperature)zqsn:  -19154931.9953332
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.44272939149195
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.835719187145231E-003
  (zap_snow_temperature)zqsn:  -106437411.927501
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.15576528089987
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.699002914518188E-003
  (zap_snow_temperature)zqsn:  -109416766.245080
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.42889667041710
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.238377455506163E-003
  (zap_snow_temperature)zqsn:  -109226945.391994
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.4846682305419
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.227740361911358E-002
  (zap_snow_temperature)zqsn:  -102238385.273138
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   59.7311628887148
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.668773410411266E-002
  (zap_snow_temperature)zqsn:  -68708036.4156010
  
 Finished writing ./history/iceh_inst.1994-10-09-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   39.1846965048705
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.521950447396171E-003
  (zap_snow_temperature)zqsn:  -82987419.6230451
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.92805420324040
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.034811417473445E-003
  (zap_snow_temperature)zqsn:  -104710160.889832
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.2555850675493
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.593467892695220E-003
  (zap_snow_temperature)zqsn:  -99617673.4897546
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.2846577333899
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.919028393505104E-003
  (zap_snow_temperature)zqsn:  -58593648.5684487
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   131.297579492142
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.079699230093968E-003
  (zap_snow_temperature)zqsn:  -18970808.2045510
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.2672066159789
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.454129448914594E-003
  (zap_snow_temperature)zqsn:  -93354776.7460270
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.58970983202660
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.367363265015067E-003
  (zap_snow_temperature)zqsn:  -107030243.460938
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.30952825526368
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.335751470939731E-003
  (zap_snow_temperature)zqsn:  -104445044.053157
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   51.0899102576827
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.064087695794855E-003
  (zap_snow_temperature)zqsn:  -74713534.1691157
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   111.720196823298
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.243232487779053E-003
  (zap_snow_temperature)zqsn:  -32576697.6117447
  
 Finished writing ./history/iceh_inst.1994-10-09-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   27.4021010062516
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.300936516947796E-003
  (zap_snow_temperature)zqsn:  -91176087.8426752
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.50361425668168
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.211796076957909E-003
  (zap_snow_temperature)zqsn:  -106395098.163891
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.92486467786594
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.182029285318728E-003
  (zap_snow_temperature)zqsn:  -103322417.546177
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   57.7112704159936
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.534818585793727E-003
  (zap_snow_temperature)zqsn:  -70111821.2862927
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   119.168294365027
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.670336730090758E-003
  (zap_snow_temperature)zqsn:  -27400418.7821936
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   17.3676340304686
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.755592755633390E-004
  (zap_snow_temperature)zqsn:  -98149841.7015049
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.66104235158596
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.167608024210334E-003
  (zap_snow_temperature)zqsn:  -107675648.786495
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.63843653806636
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.185177617196726E-003
  (zap_snow_temperature)zqsn:  -105606419.374775
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   41.3435240455305
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.727590759606311E-003
  (zap_snow_temperature)zqsn:  -81487077.6588372
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   102.613092324535
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.673415989962004E-003
  (zap_snow_temperature)zqsn:  -38905953.0962945
  
 Finished writing ./history/iceh_inst.1994-10-09-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   16.6207098816838
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.397157476992990E-004
  (zap_snow_temperature)zqsn:  -98668939.0464274
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.74542560111959
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.113491896364881E-003
  (zap_snow_temperature)zqsn:  -107617004.115734
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.90276042441697
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.142545290719349E-003
  (zap_snow_temperature)zqsn:  -105422719.560239
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   41.7656502679598
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.610796128967967E-003
  (zap_snow_temperature)zqsn:  -81193708.3767733
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   104.486067998157
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.347747301557119E-003
  (zap_snow_temperature)zqsn:  -37604272.4626411
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   17.2132748741836
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.160488642160570E-004
  (zap_snow_temperature)zqsn:  -98257118.2279399
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.90029539532953
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.098829898457198E-003
  (zap_snow_temperature)zqsn:  -107509372.706154
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.33587210441022
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.139501680434896E-003
  (zap_snow_temperature)zqsn:  -105121715.604877
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   43.0465032493875
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.534417001590844E-003
  (zap_snow_temperature)zqsn:  -80303541.1717407
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   107.385970223092
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.041392240023576E-003
  (zap_snow_temperature)zqsn:  -35588898.4143556
  
 Finished writing ./history/iceh_inst.1994-10-09-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   16.6031466191405
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.850670820638943E-004
  (zap_snow_temperature)zqsn:  -98681145.1626298
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.77764594078499
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.057737658109476E-003
  (zap_snow_temperature)zqsn:  -107594611.624073
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.23327524183646
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.111519565000201E-003
  (zap_snow_temperature)zqsn:  -105193018.372429
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   41.6352686575832
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.482506481399602E-003
  (zap_snow_temperature)zqsn:  -81284320.9883528
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   106.960661178636
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.013562418085681E-003
  (zap_snow_temperature)zqsn:  -35884479.6940719
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   16.2518435357025
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.636958237693284E-004
  (zap_snow_temperature)zqsn:  -98925293.7795575
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.71525345799103
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.034145274675574E-003
  (zap_snow_temperature)zqsn:  -107637973.151765
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.24322267279925
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.100158281094010E-003
  (zap_snow_temperature)zqsn:  -105186105.106858
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.7984961546337
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.442222686289087E-003
  (zap_snow_temperature)zqsn:  -81865861.1424527
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   107.137432022459
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.964490388506759E-003
  (zap_snow_temperature)zqsn:  -35761627.4930312
  
 Finished writing ./history/iceh_inst.1994-10-09-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.4434996529202
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.413980563585248E-004
  (zap_snow_temperature)zqsn:  -99487076.6112135
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.46164912826219
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.004187016427757E-003
  (zap_snow_temperature)zqsn:  -107814223.088840
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.02417628734042
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.080734900187526E-003
  (zap_snow_temperature)zqsn:  -105338337.963824
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   38.7661406347760
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.417310112488224E-003
  (zap_snow_temperature)zqsn:  -83278307.5816434
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   106.073097528745
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.024956604891239E-003
  (zap_snow_temperature)zqsn:  -36501318.6794728
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.5072561887974
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.723003469193542E-004
  (zap_snow_temperature)zqsn:  -100832727.093910
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.94974302103464
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.867719957507958E-004
  (zap_snow_temperature)zqsn:  -108169987.595241
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.12464200729955
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.676620365849676E-004
  (zap_snow_temperature)zqsn:  -105963496.297767
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   32.8993376460185
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.336630084654628E-003
  (zap_snow_temperature)zqsn:  -87355618.3227701
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   101.067525706525
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.185215713404480E-003
  (zap_snow_temperature)zqsn:  -39980090.9844795
  
 Finished writing ./history/iceh_inst.1994-10-09-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.8774019188066
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.526923811177714E-004
  (zap_snow_temperature)zqsn:  -101270463.214468
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.74764793869339
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.630209248898520E-004
  (zap_snow_temperature)zqsn:  -108310439.635567
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.86925846757887
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.532258450814664E-004
  (zap_snow_temperature)zqsn:  -106140982.750202
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.2963572170755
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.332363941346851E-003
  (zap_snow_temperature)zqsn:  -89164637.6612768
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   100.360989978078
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.223624119258664E-003
  (zap_snow_temperature)zqsn:  -40471119.1850351
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.9899561219677
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.213603329974883E-004
  (zap_snow_temperature)zqsn:  -101887220.294355
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.48700337654492
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.186175336131932E-004
  (zap_snow_temperature)zqsn:  -108491582.393369
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.48174415923564
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.146946403130534E-004
  (zap_snow_temperature)zqsn:  -106410297.444214
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   27.1977656824779
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.301611567251219E-003
  (zap_snow_temperature)zqsn:  -91318096.8059915
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   98.5144730355517
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.281689291149163E-003
  (zap_snow_temperature)zqsn:  -41754411.5297523
  
 Finished writing ./history/iceh_inst.1994-10-09-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.4783936768088
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.042993965162136E-004
  (zap_snow_temperature)zqsn:  -102242745.962491
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.32077044978305
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.007778948922183E-004
  (zap_snow_temperature)zqsn:  -108607110.952810
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.28531762179821
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.051014562122275E-004
  (zap_snow_temperature)zqsn:  -106546809.959203
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   25.7760302001770
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.283723888425773E-003
  (zap_snow_temperature)zqsn:  -92306174.5314810
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   98.0787925281703
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.305791207671633E-003
  (zap_snow_temperature)zqsn:  -42057200.7687722
  
istep1:     31056    idate:  19941010    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.0318924318763
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.615666949107919E-004
  (zap_snow_temperature)zqsn:  -99773135.3976946
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.99179820566868
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.134550550230413E-003
  (zap_snow_temperature)zqsn:  -108140760.083024
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.36602487326860
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.308332564640608E-003
  (zap_snow_temperature)zqsn:  -105100760.033576
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   35.1570445748456
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.651289476487689E-003
  (zap_snow_temperature)zqsn:  -85786557.1613738
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   114.270051797457
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.837833803869338E-003
  (zap_snow_temperature)zqsn:  -30804599.4018033
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.69475394575078413E+06   1.58127824685175270E+07
total ice extent(km^2) =    7.21868795668649487E+06   1.85402885984078497E+07
total ice volume (m^3) =    8.07202006637073926E+12   1.77552140595963281E+13
total snw volume (m^3) =    6.43984836166177612E+11   4.49468461926346680E+12
tot kinetic energy (J) =    3.48572958252081914E+13   1.84781336833323687E+14
rms ice speed    (m/s) =        0.09568404168911844       0.14423284413256657
average albedo         =        0.90524177893380087       0.91508232330592054
max ice volume     (m) =        9.84547567950631830       7.79591244901290015
max ice speed    (m/s) =        1.00661406390165475       0.88375942811816299
max strength    (kN/m) =      238.74219205686588907     193.80703108240223287
  
 Finished writing ./history/iceh_inst.1994-10-10-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.1927816563561
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.513245590745772E-004
  (zap_snow_temperature)zqsn:  -100356300.604466
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.76502629941629
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.121846531531954E-003
  (zap_snow_temperature)zqsn:  -108298362.022432
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.05035790108656
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.310701372439745E-003
  (zap_snow_temperature)zqsn:  -105320142.265903
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   33.6241843426093
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.653440716588427E-003
  (zap_snow_temperature)zqsn:  -86851864.3655734
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   112.242052325811
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.089972339634913E-003
  (zap_snow_temperature)zqsn:  -32214018.4746080
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   20.1149215279095
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.317120798283415E-004
  (zap_snow_temperature)zqsn:  -96240531.8365334
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.09328474475333
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.841315602881757E-003
  (zap_snow_temperature)zqsn:  -107375248.968091
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.5159524954293
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.226615231360831E-003
  (zap_snow_temperature)zqsn:  -102216643.334727
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   51.8575639008466
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.274861058702041E-003
  (zap_snow_temperature)zqsn:  -74180030.2401896
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   131.929831921252
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.191466572364840E-003
  (zap_snow_temperature)zqsn:  -18531405.4113680
  
 Finished writing ./history/iceh_inst.1994-10-10-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.0007058289844
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.228468295956343E-004
  (zap_snow_temperature)zqsn:  -97014889.4629724
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.90770319562598
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.851340146523803E-003
  (zap_snow_temperature)zqsn:  -107504224.433104
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.2059246140885
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.255964369343551E-003
  (zap_snow_temperature)zqsn:  -102432106.511701
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   50.2396784789059
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.321488440237861E-003
  (zap_snow_temperature)zqsn:  -75304428.2507300
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   130.682109540495
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.393148930433107E-003
  (zap_snow_temperature)zqsn:  -19398547.5115471
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.3151039725198
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.109537785683447E-003
  (zap_snow_temperature)zqsn:  -94711449.0411782
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.91743521465696
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.503227591262963E-003
  (zap_snow_temperature)zqsn:  -106802480.874518
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.2748620305857
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.147535383008692E-003
  (zap_snow_temperature)zqsn:  -99604276.3859835
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   64.9236718769345
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.704216503238340E-003
  (zap_snow_temperature)zqsn:  -65099346.5189680
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   140.719566910909
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.737063139856780E-003
  (zap_snow_temperature)zqsn:  -12422715.3882568
  
 Finished writing ./history/iceh_inst.1994-10-10-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   21.1060762748958
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.113140297206777E-003
  (zap_snow_temperature)zqsn:  -95551699.1104729
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.71287376291480
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.543663235663999E-003
  (zap_snow_temperature)zqsn:  -106944646.992249
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.9210072700988
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.228056549774197E-003
  (zap_snow_temperature)zqsn:  -99850198.3674268
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.2573160297864
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.811277453014283E-003
  (zap_snow_temperature)zqsn:  -66257430.5056190
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   139.737706252813
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.934050244205950E-003
  (zap_snow_temperature)zqsn:  -13105088.9084199
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.0548445520053
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.073915545941758E-003
  (zap_snow_temperature)zqsn:  -96977264.1332473
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.19220661289778
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.421578144628898E-003
  (zap_snow_temperature)zqsn:  -107306500.248168
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.4356375931493
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.081000756808206E-003
  (zap_snow_temperature)zqsn:  -100882500.585513
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   57.6600285923579
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.845140088022861E-003
  (zap_snow_temperature)zqsn:  -70147433.3288831
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   136.382318770131
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.364091548225375E-003
  (zap_snow_temperature)zqsn:  -15437016.1011342
  
 Finished writing ./history/iceh_inst.1994-10-10-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   17.9543864564570
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.075435080473895E-003
  (zap_snow_temperature)zqsn:  -97742060.5004915
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.95814830819605
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.446670890359167E-003
  (zap_snow_temperature)zqsn:  -107469166.088770
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.9925939900851
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.141985863800021E-003
  (zap_snow_temperature)zqsn:  -101190407.028771
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   55.8804552876304
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.946779927468789E-003
  (zap_snow_temperature)zqsn:  -71384201.1842026
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   135.211238947780
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.625987113112248E-003
  (zap_snow_temperature)zqsn:  -16250893.1560717
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   20.5671467981669
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.276373835588391E-003
  (zap_snow_temperature)zqsn:  -95926244.3182100
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.91178478464227
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.277849272873435E-003
  (zap_snow_temperature)zqsn:  -106806407.810369
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   17.8245105432858
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.397885161314786E-003
  (zap_snow_temperature)zqsn:  -97832321.6626272
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   73.1665513232978
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.362451375559676E-003
  (zap_snow_temperature)zqsn:  -59370710.1613345
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.277525065221
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.694099297900595E-003
  (zap_snow_temperature)zqsn:  -9255025.63017240
  
 Finished writing ./history/iceh_inst.1994-10-10-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.5190441673620
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.290209103957088E-003
  (zap_snow_temperature)zqsn:  -96654654.6845667
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.68429608755341
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.339212950504071E-003
  (zap_snow_temperature)zqsn:  -106964507.905072
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   17.3902497570796
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.525513741253988E-003
  (zap_snow_temperature)zqsn:  -98134124.2238248
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   71.6155478506887
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.527332989999459E-003
  (zap_snow_temperature)zqsn:  -60448626.5547284
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.597627531896
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.882603563350736E-003
  (zap_snow_temperature)zqsn:  -9727540.81788291
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.7028439483714
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.546967833785833E-003
  (zap_snow_temperature)zqsn:  -94441977.5127608
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.55256345882823
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.251589710349776E-003
  (zap_snow_temperature)zqsn:  -106361079.447384
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.8777963320431
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.050183860726867E-003
  (zap_snow_temperature)zqsn:  -94320389.1051567
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   90.0942698540688
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.686700769876619E-003
  (zap_snow_temperature)zqsn:  -47606284.3368193
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.117129580486
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.718012081440185E-004
  (zap_snow_temperature)zqsn:  -4501637.28415382
  
 Finished writing ./history/iceh_inst.1994-10-10-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.2860483381799
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.815935912086215E-003
  (zap_snow_temperature)zqsn:  -91951722.1259317
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.69408856572507
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.531443869121209E-003
  (zap_snow_temperature)zqsn:  -106262722.328592
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   23.2948667626439
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.425102454952234E-003
  (zap_snow_temperature)zqsn:  -94030533.4972977
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   89.8521584438587
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.884461517706175E-003
  (zap_snow_temperature)zqsn:  -47774546.9246871
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.824859016092
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.074855945939685E-003
  (zap_snow_temperature)zqsn:  -4704759.48099617
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.1043815462109
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.900711184117536E-003
  (zap_snow_temperature)zqsn:  -92077976.9130144
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.14197247880191
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.426639673525279E-003
  (zap_snow_temperature)zqsn:  -106646431.966682
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   21.3546257953191
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.303997643789150E-003
  (zap_snow_temperature)zqsn:  -95378962.1647691
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   84.1130555945164
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.152705656976040E-003
  (zap_snow_temperature)zqsn:  -51763108.6229230
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.163666752978
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.405658702677668E-003
  (zap_snow_temperature)zqsn:  -5859254.88001557
  
 Finished writing ./history/iceh_inst.1994-10-10-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.0857742900176
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.012061444201547E-003
  (zap_snow_temperature)zqsn:  -92090908.5839236
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.88220502937825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.535003569257836E-003
  (zap_snow_temperature)zqsn:  -106826965.148683
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   20.7862302921081
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.530437633371799E-003
  (zap_snow_temperature)zqsn:  -95773985.6715907
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   82.5495732060720
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.411426779437537E-003
  (zap_snow_temperature)zqsn:  -52849697.6132441
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.955487513288
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.535693880684046E-003
  (zap_snow_temperature)zqsn:  -6003935.28801541
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.0831333141226
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.135334097949775E-003
  (zap_snow_temperature)zqsn:  -92092744.0093511
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.65307815763234
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.721699585973757E-003
  (zap_snow_temperature)zqsn:  -106986203.742009
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   20.6388401488885
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.898243139096624E-003
  (zap_snow_temperature)zqsn:  -95876418.8733254
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   82.6026360766788
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.677621782628386E-003
  (zap_snow_temperature)zqsn:  -52812819.9794298
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.261521051531
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.585774887276946E-003
  (zap_snow_temperature)zqsn:  -5791248.09960698
  
 Finished writing ./history/iceh_inst.1994-10-10-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   25.0388069735468
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.250222878396448E-003
  (zap_snow_temperature)zqsn:  -92818529.9295245
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.28684556333021
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.876815882168111E-003
  (zap_snow_temperature)zqsn:  -107240728.070397
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.6862367609860
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.221553897834210E-003
  (zap_snow_temperature)zqsn:  -96538459.1758500
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   80.2031515539209
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.096685379181085E-003
  (zap_snow_temperature)zqsn:  -54480413.7330560
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.848103811391
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.818972608667925E-003
  (zap_snow_temperature)zqsn:  -6078564.81315962
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   25.2658130372617
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.482219106794603E-003
  (zap_snow_temperature)zqsn:  -92660765.2553639
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.15524979123091
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.366758144785776E-003
  (zap_snow_temperature)zqsn:  -107332184.500090
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   20.4623010873606
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.187532832146986E-003
  (zap_snow_temperature)zqsn:  -95999109.9903061
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   84.3171112136280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.547221611341707E-003
  (zap_snow_temperature)zqsn:  -51621294.0487529
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.605529921980
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.617873602483922E-003
  (zap_snow_temperature)zqsn:  -4857188.81482255
  
 Finished writing ./history/iceh_inst.1994-10-10-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   23.7004107346765
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.633406394802487E-003
  (zap_snow_temperature)zqsn:  -93748688.5476145
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.66117456716491
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.545043517241616E-003
  (zap_snow_temperature)zqsn:  -107675556.899312
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   81.0335766532310
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.208774757570401E-003
  (zap_snow_temperature)zqsn:  -53903284.8975375
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.091064923297
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.944134599535636E-003
  (zap_snow_temperature)zqsn:  -5214731.69960730
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.6034187070920
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.692664446050959E-003
  (zap_snow_temperature)zqsn:  -101460876.066945
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.80240760836380
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.113569216892825E-003
  (zap_snow_temperature)zqsn:  -108967362.760339
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.78214347386993
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.156506996045419E-003
  (zap_snow_temperature)zqsn:  -106201525.928530
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   35.3410370164002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.804580036678500E-003
  (zap_snow_temperature)zqsn:  -85658686.0943422
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   124.201867907419
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.320572730522969E-003
  (zap_snow_temperature)zqsn:  -23902185.8417017
  
 Finished writing ./history/iceh_inst.1994-10-10-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.3279139961518
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.736035421448356E-003
  (zap_snow_temperature)zqsn:  -102347326.330954
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.49828781819204
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.170280759424456E-003
  (zap_snow_temperature)zqsn:  -109178719.932113
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.10165712527974
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.420015487621029E-003
  (zap_snow_temperature)zqsn:  -105284490.331073
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   32.3844859667278
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.073936774048834E-003
  (zap_snow_temperature)zqsn:  -87713429.9428435
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   121.866909470280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.911865996438578E-003
  (zap_snow_temperature)zqsn:  -25524935.2563445
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.7987117504127
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.260402703561207E-003
  (zap_snow_temperature)zqsn:  -101325151.307698
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.49690271697042
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.216298352448633E-003
  (zap_snow_temperature)zqsn:  -109179682.549760
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.59553646205507
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.240346993609500E-003
  (zap_snow_temperature)zqsn:  -104246274.069601
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.7568836028679
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.883525521680679E-003
  (zap_snow_temperature)zqsn:  -81894781.0336789
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   132.106661850103
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.931899144002019E-003
  (zap_snow_temperature)zqsn:  -18408512.1474154
  
 Finished writing ./history/iceh_inst.1994-10-10-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.1841684929819
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.386122333668524E-003
  (zap_snow_temperature)zqsn:  -102447226.580747
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.12626195354153
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.394781038226324E-003
  (zap_snow_temperature)zqsn:  -109437270.467528
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.40044606375850
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.541038215001207E-003
  (zap_snow_temperature)zqsn:  -105076837.994609
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   36.2718639911272
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.548522485992455E-003
  (zap_snow_temperature)zqsn:  -85011779.9634464
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   129.312315669832
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.145346112801436E-002
  (zap_snow_temperature)zqsn:  -20350526.8557800
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.1470990806670
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.713445730509059E-003
  (zap_snow_temperature)zqsn:  -103167969.080918
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.719083807545670
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.991758600768575E-003
  (zap_snow_temperature)zqsn:  -109720251.135432
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.75586500288066
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.622198425065173E-003
  (zap_snow_temperature)zqsn:  -105524808.940298
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   35.1650672259397
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.059236935741469E-003
  (zap_snow_temperature)zqsn:  -85780981.5793165
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   130.107960446706
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.370906609321624E-002
  (zap_snow_temperature)zqsn:  -19797569.6487486
  
 Finished writing ./history/iceh_inst.1994-10-10-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.58792615777222
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.916105954285618E-003
  (zap_snow_temperature)zqsn:  -104946543.078871
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.121684200774308
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.285144911390676E-003
  (zap_snow_temperature)zqsn:  -110135431.914146
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.83549031361498
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.132530052351868E-003
  (zap_snow_temperature)zqsn:  -106859430.941844
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   27.6631092769424
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.042808689716421E-002
  (zap_snow_temperature)zqsn:  -90994692.3147106
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   123.354014892838
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.205351212187729E-002
  (zap_snow_temperature)zqsn:  -24491426.7297756
  
istep1:     31080    idate:  19941010    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.52934162097042
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.303270831372752E-003
  (zap_snow_temperature)zqsn:  -105682238.160258
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   137.110008526322
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.303398601059786E-002
  (zap_snow_temperature)zqsn:  -14931286.2743769
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.73576958525484055E+06   1.57950680620013978E+07
total ice extent(km^2) =    7.24677344062613044E+06   1.85296853971816041E+07
total ice volume (m^3) =    8.08833582020676074E+12   1.77385561026227227E+13
total snw volume (m^3) =    6.49666692489356689E+11   4.49265196891407520E+12
tot kinetic energy (J) =    3.23008609626004766E+13   2.14399783782063875E+14
rms ice speed    (m/s) =        0.09200683897481619       0.15543266419185323
average albedo         =        0.97775653781705074       0.90266105153434739
max ice volume     (m) =        9.87788703857424899       7.77231003024412814
max ice speed    (m/s) =        0.80013959990532779       0.70802770185840325
max strength    (kN/m) =      239.93974846328771378     192.31424500493281471
  
 Finished writing ./history/iceh_inst.1994-10-10-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.49761378581666
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.720650392335558E-003
  (zap_snow_temperature)zqsn:  -109179188.371133
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.85098628671568
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.161661000933919E-002
  (zap_snow_temperature)zqsn:  -106153681.550458
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   16.1267320300893
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.166616410786738
  (zap_snow_temperature)zqsn:  -99012243.7737286
  
 Finished writing ./history/iceh_inst.1994-10-10-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.447788096393228
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.020090815251492E-003
  (zap_snow_temperature)zqsn:  -109908796.228769
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.96214288025538
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.587480180475446E-003
  (zap_snow_temperature)zqsn:  -107466389.941080
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   86.4345627006157
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.113177949560719
  (zap_snow_temperature)zqsn:  -50149707.6143261
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   125.573263938866
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.380356644252870E-002
  (zap_snow_temperature)zqsn:  -22949093.0277666
  
 Finished writing ./history/iceh_inst.1994-10-10-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.52223077925264
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.269237805611972E-003
  (zap_snow_temperature)zqsn:  -104297220.053035
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.1019949194489
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.473530721984986E-003
  (zap_snow_temperature)zqsn:  -101114375.570881
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   133.707082996080
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.622909809933835E-002
  (zap_snow_temperature)zqsn:  -17296251.4593840
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.32507853871895
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.532714992828131E-004
  (zap_snow_temperature)zqsn:  -108604116.917161
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.09914664217416
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.540979229663505E-003
  (zap_snow_temperature)zqsn:  -106676195.066622
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   64.5436448630141
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.520100347133073E-002
  (zap_snow_temperature)zqsn:  -65363457.6931024
  
 Finished writing ./history/iceh_inst.1994-10-10-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.27249383004566
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.063828639469114E-004
  (zap_snow_temperature)zqsn:  -108640662.237995
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.73301321614647
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.540495155600074E-003
  (zap_snow_temperature)zqsn:  -106235670.475043
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.3561510297852
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.208967244668895E-002
  (zap_snow_temperature)zqsn:  -62018862.1573199
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.37329772384167
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.161197366728312E-004
  (zap_snow_temperature)zqsn:  -108570605.547885
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.91248226545111
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.805861744821449E-003
  (zap_snow_temperature)zqsn:  -105415963.075157
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.6862371313933
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.009896872308944E-002
  (zap_snow_temperature)zqsn:  -56924598.9184243
  
 Finished writing ./history/iceh_inst.1994-10-10-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.03991033595920
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.389955272592960E-004
  (zap_snow_temperature)zqsn:  -108802303.114715
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.03747767092071
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.829350075809008E-003
  (zap_snow_temperature)zqsn:  -105329093.768264
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   76.6424469405343
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.982857932405531E-002
  (zap_snow_temperature)zqsn:  -56955032.2252675
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.61207126484378
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.039824061297868E-004
  (zap_snow_temperature)zqsn:  -108404662.712359
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.3019983785069
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.146973133538712E-003
  (zap_snow_temperature)zqsn:  -103060317.166905
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   91.8734594693755
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.976357479462071E-002
  (zap_snow_temperature)zqsn:  -46369783.1379734
  
 Finished writing ./history/iceh_inst.1994-10-10-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.19646221006961
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.962059471927655E-004
  (zap_snow_temperature)zqsn:  -108693502.693246
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.0027982239298
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.207314812506685E-003
  (zap_snow_temperature)zqsn:  -103268255.290333
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   89.6594763765572
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.128790759253070E-002
  (zap_snow_temperature)zqsn:  -47908457.1078203
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.50419909748214
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.098045742397296E-003
  (zap_snow_temperature)zqsn:  -107784651.711232
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.0411647279630
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.989514226475754E-003
  (zap_snow_temperature)zqsn:  -96986771.3373603
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   115.868437893328
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.657476685455940E-002
  (zap_snow_temperature)zqsn:  -29693753.0328949
  
 Finished writing ./history/iceh_inst.1994-10-10-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.21205068278695
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.724829671742962E-004
  (zap_snow_temperature)zqsn:  -107987689.016477
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.0704791825252
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.059410608737603E-003
  (zap_snow_temperature)zqsn:  -96966398.3777286
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   115.113455469411
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.706428600204164E-002
  (zap_snow_temperature)zqsn:  -30218450.7178687
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.31688126610964
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.807136775865447E-004
  (zap_snow_temperature)zqsn:  -108609813.857679
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.8132896194011
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.436191602221560E-003
  (zap_snow_temperature)zqsn:  -99925059.9803086
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   103.674006368146
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.071623063554617E-002
  (zap_snow_temperature)zqsn:  -38168639.0542657
  
 Finished writing ./history/iceh_inst.1994-10-10-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.17841486278216
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.926265224277611E-004
  (zap_snow_temperature)zqsn:  -108706045.238664
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.4466708342515
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.443535730220063E-003
  (zap_snow_temperature)zqsn:  -99484872.7036119
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   104.264159224165
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.948738455749095E-002
  (zap_snow_temperature)zqsn:  -37758494.6223895
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.92033837090153
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.810259514909425E-004
  (zap_snow_temperature)zqsn:  -108885403.238991
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.0395368307494
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.042478123337761E-003
  (zap_snow_temperature)zqsn:  -99767822.6933658
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   101.710762428573
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.896344727557219E-002
  (zap_snow_temperature)zqsn:  -39533054.3273906
  
 Finished writing ./history/iceh_inst.1994-10-10-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.71825240730362
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.149847538700192E-004
  (zap_snow_temperature)zqsn:  -109025848.941972
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.3322402494840
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.061963425878700E-003
  (zap_snow_temperature)zqsn:  -99564399.6714136
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   101.217167600499
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.867745349284895E-002
  (zap_snow_temperature)zqsn:  -39876092.8610054
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.749290673032328
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.056926475688141E-004
  (zap_snow_temperature)zqsn:  -109699257.968056
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.65359264255630
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.446127917356036E-003
  (zap_snow_temperature)zqsn:  -104205926.185276
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.8052227121224
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.983427392761002E-002
  (zap_snow_temperature)zqsn:  -58231866.3195292
  
 Finished writing ./history/iceh_inst.1994-10-10-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.405997943100281
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.709371007398264E-004
  (zap_snow_temperature)zqsn:  -109937839.549504
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.98724983491739
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.492189644715403E-003
  (zap_snow_temperature)zqsn:  -104669021.109729
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   70.2456794970790
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.223939864600552E-002
  (zap_snow_temperature)zqsn:  -61400657.6631200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  9.085758099216258E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.204205902330405E-004
  (zap_snow_temperature)zqsn:  -110156855.798362
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.04984335919764
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.955954693898359E-003
  (zap_snow_temperature)zqsn:  -106015479.862225
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.0255234595081
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.337404803892188E-002
  (zap_snow_temperature)zqsn:  -69893421.7061110
  
 Finished writing ./history/iceh_inst.1994-10-10-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  4.053056725587851E-003
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.011486282577169E-004
  (zap_snow_temperature)zqsn:  -110217183.206637
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.03244387428091
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.979860414690381E-003
  (zap_snow_temperature)zqsn:  -106027572.156252
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   57.3081701881856
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.352449727132226E-002
  (zap_snow_temperature)zqsn:  -70391967.8826147
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.90449829971024
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.417532960560369E-003
  (zap_snow_temperature)zqsn:  -105421511.771667
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   62.1264695757705
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.485426946041920E-002
  (zap_snow_temperature)zqsn:  -67043346.1742310
  
 Finished writing ./history/iceh_inst.1994-10-10-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.34583419886998
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.451616985958208E-003
  (zap_snow_temperature)zqsn:  -105809772.148469
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.2787108315817
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.711413773596043E-002
  (zap_snow_temperature)zqsn:  -69717461.5462674
  
istep1:     31104    idate:  19941011    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.70564266078958
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.963933169925452E-003
  (zap_snow_temperature)zqsn:  -105559712.463604
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   60.3140477480606
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.087977784739923E-002
  (zap_snow_temperature)zqsn:  -68302943.0960529
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.77995054735720251E+06   1.57735749863020387E+07
total ice extent(km^2) =    7.27403712925215997E+06   1.85202230565482974E+07
total ice volume (m^3) =    8.10407814972751563E+12   1.77245105678166875E+13
total snw volume (m^3) =    6.55862207975391968E+11   4.49244811537275781E+12
tot kinetic energy (J) =    3.60482592117037344E+13   2.31415402987384531E+14
rms ice speed    (m/s) =        0.09709274483937991       0.16154172207359732
average albedo         =        0.91029088608202047       0.91338926416059030
max ice volume     (m) =        9.89423953776164211       7.72692946751267939
max ice speed    (m/s) =        0.88140248172823865       0.71618712485419456
max strength    (kN/m) =      240.49568859684501376     190.63437955693180470
  
 Finished writing ./history/iceh_inst.1994-10-11-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.55756559286714
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.060394942247096E-003
  (zap_snow_temperature)zqsn:  -107052583.064269
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   46.3664592972609
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.265594852898559E-002
  (zap_snow_temperature)zqsn:  -77996238.1175897
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.40621912714697
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.563248013993963E-003
  (zap_snow_temperature)zqsn:  -108547725.831015
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   29.5683994926537
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.732106729813713E-002
  (zap_snow_temperature)zqsn:  -89670553.7205955
  
 Finished writing ./history/iceh_inst.1994-10-11-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.533960075951515
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.655714027260336E-003
  (zap_snow_temperature)zqsn:  -109848908.426415
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.97846838530637
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.104717952440613
  (zap_snow_temperature)zqsn:  -103285164.041580
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.48253160788302
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.156980931460644E-003
  (zap_snow_temperature)zqsn:  -108494690.183153
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   33.7372622545610
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.107271967475274
  (zap_snow_temperature)zqsn:  -86773277.4783252
  
 Finished writing ./history/iceh_inst.1994-10-11-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.44047803308679
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.064200187938013E-003
  (zap_snow_temperature)zqsn:  -107828936.576565
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   43.5365345709879
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.389196636619417E-002
  (zap_snow_temperature)zqsn:  -79962979.2038548
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.75631145243308
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.299764114473288E-003
  (zap_snow_temperature)zqsn:  -106219478.666788
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   64.8787559317101
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.489265344339451E-002
  (zap_snow_temperature)zqsn:  -65130562.2025801
  
 Finished writing ./history/iceh_inst.1994-10-11-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.62501332171210
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.521556965876200E-003
  (zap_snow_temperature)zqsn:  -107700688.241677
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   50.5194340090824
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.129063887914487
  (zap_snow_temperature)zqsn:  -75110003.7523679
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   78.0361142714574
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.190580259292804
  (zap_snow_temperature)zqsn:  -55986461.3036226
  
 Finished writing ./history/iceh_inst.1994-10-11-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.25062804381053
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.886104274908704E-003
  (zap_snow_temperature)zqsn:  -108655858.522113
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   72.9868947296563
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.221721160418938
  (zap_snow_temperature)zqsn:  -59495567.9007835
  
 Finished writing ./history/iceh_inst.1994-10-11-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.74105729125087
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.209005086103406E-002
  (zap_snow_temperature)zqsn:  -109010000.003726
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   37.5956025707854
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.237060185595561
  (zap_snow_temperature)zqsn:  -84091808.1253555
  
 Finished writing ./history/iceh_inst.1994-10-11-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.12661300977814
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.467336256777048
  (zap_snow_temperature)zqsn:  -108742046.490464
  
 Finished writing ./history/iceh_inst.1994-10-11-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   31.5044946413398
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.475775414185666
  (zap_snow_temperature)zqsn:  -88325006.3141617
  
 Finished writing ./history/iceh_inst.1994-10-11-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   51.9157723300836
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.211581401890611
  (zap_snow_temperature)zqsn:  -74139576.5460385
  
 Finished writing ./history/iceh_inst.1994-10-11-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   81.2941694301265
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.284173294090138
  (zap_snow_temperature)zqsn:  -53722178.1294507
  
 Finished writing ./history/iceh_inst.1994-10-11-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   82.7334179822614
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.146228000830949
  (zap_snow_temperature)zqsn:  -52721929.1706880
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   140.405552586438
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.192614665250215E-002
  (zap_snow_temperature)zqsn:  -12640949.0634775
  
 Finished writing ./history/iceh_inst.1994-10-11-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.520332371442
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.827088269869843E-002
  (zap_snow_temperature)zqsn:  -8391299.40849535
  
istep1:     31128    idate:  19941011    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.795861981975
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.159032550680797E-003
  (zap_snow_temperature)zqsn:  -1250011.83976722
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.81456798176072538E+06   1.57744243902135305E+07
total ice extent(km^2) =    7.30471952642032038E+06   1.85068817479013912E+07
total ice volume (m^3) =    8.11901444204431934E+12   1.77166661100091055E+13
total snw volume (m^3) =    6.60458137863537109E+11   4.49229428153567285E+12
tot kinetic energy (J) =    3.14398128667845234E+13   2.12898125488949250E+14
rms ice speed    (m/s) =        0.09058433153101990       0.15497555730641388
average albedo         =        0.98023458455498058       0.89704569629774855
max ice volume     (m) =        9.94305431091840042       7.71157381973275413
max ice speed    (m/s) =        0.78532644095818660       0.69382491142159575
max strength    (kN/m) =      243.21528395177500670     188.70196194909934206
  
 Finished writing ./history/iceh_inst.1994-10-11-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.187576597241
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.284977987699568E-003
  (zap_snow_temperature)zqsn:  -977778.016449465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.783058826737
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.059224990746172E-004
  (zap_snow_temperature)zqsn:  -563929.776594599
  
 Finished writing ./history/iceh_inst.1994-10-11-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.031026858402
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.294529083387981E-004
  (zap_snow_temperature)zqsn:  -391596.953947705
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.413254980671
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.769749910343714E-005
  (zap_snow_temperature)zqsn:  -125956.053532950
  
 Finished writing ./history/iceh_inst.1994-10-11-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.486180823142
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.797037570019267E-005
  (zap_snow_temperature)zqsn:  -75274.0515326385
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.33274649553477
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.403789896651483E-003
  (zap_snow_temperature)zqsn:  -108598787.840533
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.528212399092
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.055969407411061E-005
  (zap_snow_temperature)zqsn:  -46062.9468788173
  
 Finished writing ./history/iceh_inst.1994-10-11-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.528124217012
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.898063099069667E-005
  (zap_snow_temperature)zqsn:  -46124.2316608995
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   70.0260691873697
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.760853286334964E-003
  (zap_snow_temperature)zqsn:  -61553282.4361618
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.517890576245
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.040667054908928E-005
  (zap_snow_temperature)zqsn:  -53236.4073212001
  
 Finished writing ./history/iceh_inst.1994-10-11-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.519618672938
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.866501296364741E-005
  (zap_snow_temperature)zqsn:  -52035.4146813430
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   72.3164592464818
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.122679595862444E-003
  (zap_snow_temperature)zqsn:  -59961507.1528801
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.106700762261
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.146764805495248E-004
  (zap_snow_temperature)zqsn:  -339005.104244000
  
 Finished writing ./history/iceh_inst.1994-10-11-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   139.551757939548
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.065247876610407E-003
  (zap_snow_temperature)zqsn:  -13234319.2671727
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.089718250041
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.116898361117164E-004
  (zap_snow_temperature)zqsn:  -350807.610586841
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   112.683274517563
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.793040968573646E-003
  (zap_snow_temperature)zqsn:  -31907377.8757841
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.218980774587
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.661978742582731E-003
  (zap_snow_temperature)zqsn:  -5820812.74127767
  
 Finished writing ./history/iceh_inst.1994-10-11-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   114.660585671044
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.492450793939669E-003
  (zap_snow_temperature)zqsn:  -30533186.1703382
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.909506750797
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.626707499467877E-003
  (zap_snow_temperature)zqsn:  -6035890.99833133
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   52.1165395890494
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.559443827954721E-003
  (zap_snow_temperature)zqsn:  -74000047.3164024
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   109.824195214358
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.197971574571474E-003
  (zap_snow_temperature)zqsn:  -33894380.8099255
  
 Finished writing ./history/iceh_inst.1994-10-11-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   53.6986789987771
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.451461435215585E-003
  (zap_snow_temperature)zqsn:  -72900492.0694299
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   108.440283316222
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.013174232423367E-003
  (zap_snow_temperature)zqsn:  -34856171.9008923
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.8831342713777
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.242411739712595E-003
  (zap_snow_temperature)zqsn:  -88756839.3440780
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   75.7930265322115
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.446590060499967E-003
  (zap_snow_temperature)zqsn:  -57545362.4206436
  
 Finished writing ./history/iceh_inst.1994-10-11-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.6592685238324
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.248814100223655E-003
  (zap_snow_temperature)zqsn:  -88912421.5613069
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   72.4377412730218
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.465660531268719E-003
  (zap_snow_temperature)zqsn:  -59877218.5700753
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   28.7349977110247
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.142379992376015E-003
  (zap_snow_temperature)zqsn:  -90249751.2907920
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.5726806103375
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.358196654808573E-003
  (zap_snow_temperature)zqsn:  -63953318.4294277
  
 Finished writing ./history/iceh_inst.1994-10-11-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   28.4814667087111
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.153201703119305E-003
  (zap_snow_temperature)zqsn:  -90425950.2667800
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.8124047292999
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.353698182685216E-003
  (zap_snow_temperature)zqsn:  -65871654.9612312
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.223160183609554
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.140950552341547E-004
  (zap_snow_temperature)zqsn:  -110064908.135595
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   33.0790369154442
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.467762056235025E-003
  (zap_snow_temperature)zqsn:  -87230730.9245046
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.0239287925440
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.642687554356577E-003
  (zap_snow_temperature)zqsn:  -62249749.9677578
  
 Finished writing ./history/iceh_inst.1994-10-11-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.1501613011115
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.732768382893547E-003
  (zap_snow_temperature)zqsn:  -102470860.898954
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   32.7450656987211
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.490801968512871E-003
  (zap_snow_temperature)zqsn:  -87462834.2407028
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.5585066046629
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.693926185057353E-003
  (zap_snow_temperature)zqsn:  -63963169.0798914
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.7924206154826
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.955320750636088E-003
  (zap_snow_temperature)zqsn:  -102024503.520652
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   34.4897853055288
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.646358260424408E-003
  (zap_snow_temperature)zqsn:  -86250289.0083636
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   67.4148631992620
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.870499530244610E-003
  (zap_snow_temperature)zqsn:  -63368018.3737769
  
 Finished writing ./history/iceh_inst.1994-10-11-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.123213055897822
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.547519362793217E-005
  (zap_snow_temperature)zqsn:  -110134369.390412
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   57.5083397269307
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.063752518996047E-002
  (zap_snow_temperature)zqsn:  -70252854.0565777
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   143.389813776304
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.398629514440995E-003
  (zap_snow_temperature)zqsn:  -10566947.2217445
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.533281566741
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.124580875133130E-005
  (zap_snow_temperature)zqsn:  -42539.9767465760
  
istep1:     31152    idate:  19941012    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.4105740537060
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.499813815778601E-003
  (zap_snow_temperature)zqsn:  -101594899.244155
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   54.7524690852961
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.107248653738558E-002
  (zap_snow_temperature)zqsn:  -72168129.0351009
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   142.596771575654
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.513612050848893E-003
  (zap_snow_temperature)zqsn:  -11118095.6903523
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.533384429261
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.160482115370907E-005
  (zap_snow_temperature)zqsn:  -42468.4893519055
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.85507519683390576E+06   1.57697455890928619E+07
total ice extent(km^2) =    7.34194195640674140E+06   1.85009259475399926E+07
total ice volume (m^3) =    8.13537854667234277E+12   1.77136562980423516E+13
total snw volume (m^3) =    6.64843651042409912E+11   4.49290863743471777E+12
tot kinetic energy (J) =    3.13921800761147383E+13   1.76851910989644875E+14
rms ice speed    (m/s) =        0.09041867068745162       0.14125814247763910
average albedo         =        0.91112971224499850       0.91834400589533616
max ice volume     (m) =       10.01111660418057880       7.67123858505627876
max ice speed    (m/s) =        0.81041837103512082       0.76629086466299423
max strength    (kN/m) =      248.19056450393557611     187.25655287077404410
  
 Finished writing ./history/iceh_inst.1994-10-12-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.3653779900531
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.474797438544192E-003
  (zap_snow_temperature)zqsn:  -101626309.604473
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   54.7587194281643
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.116792497527498E-002
  (zap_snow_temperature)zqsn:  -72163785.1718144
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   142.448657359334
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.539686110233703E-003
  (zap_snow_temperature)zqsn:  -11221032.1084103
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.535198115326
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.136150736814934E-005
  (zap_snow_temperature)zqsn:  -41208.0138110783
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.1257768325331
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.466932153708138E-003
  (zap_snow_temperature)zqsn:  -101792827.616926
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   54.6688018451914
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.126477417623620E-002
  (zap_snow_temperature)zqsn:  -72226276.0936289
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   142.249788427338
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.571561957679105E-003
  (zap_snow_temperature)zqsn:  -11359242.0387686
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.537516971362
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.102333139083064E-005
  (zap_snow_temperature)zqsn:  -39596.4552426460
  
 Finished writing ./history/iceh_inst.1994-10-12-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.3113539023184
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.513636493443154E-003
  (zap_snow_temperature)zqsn:  -101663855.264967
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   55.2999948835438
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.133148743271952E-002
  (zap_snow_temperature)zqsn:  -71787609.5558347
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   142.339630246840
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.564756417521556E-003
  (zap_snow_temperature)zqsn:  -11296803.7710511
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.540018106755
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.054528391902906E-005
  (zap_snow_temperature)zqsn:  -37858.2161672273
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.3653933732028
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.600796433443672E-003
  (zap_snow_temperature)zqsn:  -101626298.913492
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   56.0432033863713
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.141314059642402E-002
  (zap_snow_temperature)zqsn:  -71271094.5105397
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   142.553198511968
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.547993656966717E-003
  (zap_snow_temperature)zqsn:  -11148378.0981525
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.542182147305
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.013610530089631E-005
  (zap_snow_temperature)zqsn:  -36354.2512661692
  
 Finished writing ./history/iceh_inst.1994-10-12-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.6607038241230
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.705121699199020E-003
  (zap_snow_temperature)zqsn:  -101421064.056311
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   57.0463442167963
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.153335609484226E-002
  (zap_snow_temperature)zqsn:  -70573931.6962109
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   143.038443860180
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.510570457578049E-003
  (zap_snow_temperature)zqsn:  -10811142.2860519
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.544120376827
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.788674900133469E-006
  (zap_snow_temperature)zqsn:  -35007.2205126612
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.7688933749293
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.823587164021578E-003
  (zap_snow_temperature)zqsn:  -101345874.482292
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.1069830466121
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.165266042386448E-002
  (zap_snow_temperature)zqsn:  -69836808.9222655
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   143.543153636788
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.470215230509257E-003
  (zap_snow_temperature)zqsn:  -10460379.0855048
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.545793955368
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.486144983298350E-006
  (zap_snow_temperature)zqsn:  -33844.1168985222
  
 Finished writing ./history/iceh_inst.1994-10-12-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.9643760505599
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.935628119311541E-003
  (zap_snow_temperature)zqsn:  -101210017.932382
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.9434613425555
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.183336101552574E-002
  (zap_snow_temperature)zqsn:  -69255473.2361508
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   143.958513623323
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.447539837058905E-003
  (zap_snow_temperature)zqsn:  -10171712.2020629
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.547124861239
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.315597985387195E-006
  (zap_snow_temperature)zqsn:  -32919.1639358568
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.1556826806574
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.960278580533563E-003
  (zap_snow_temperature)zqsn:  -100382083.650597
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   61.8745526313090
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.144538969293623E-002
  (zap_snow_temperature)zqsn:  -67218423.4122929
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.684679445384
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.364638799843965E-003
  (zap_snow_temperature)zqsn:  -9667041.47904725
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.548732749286
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.888542498320047E-006
  (zap_snow_temperature)zqsn:  -31801.7139012616
  
 Finished writing ./history/iceh_inst.1994-10-12-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.1632013149526
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.186425591600746E-003
  (zap_snow_temperature)zqsn:  -101071838.350134
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   60.0325292287679
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.211881546826768E-002
  (zap_snow_temperature)zqsn:  -68498592.8365909
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.562725628057
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.417186111187738E-003
  (zap_snow_temperature)zqsn:  -9751796.94301283
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.548649655746
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.168578674346428E-006
  (zap_snow_temperature)zqsn:  -31859.4622496492
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.3541890627003
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.280360795204156E-003
  (zap_snow_temperature)zqsn:  -100939105.685205
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   60.7639246377492
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.217455098333232E-002
  (zap_snow_temperature)zqsn:  -67990287.6552571
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.523786924859
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.432390775739190E-003
  (zap_snow_temperature)zqsn:  -9778858.56296181
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.549544893863
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.063498762558894E-006
  (zap_snow_temperature)zqsn:  -31237.2896630391
  
 Finished writing ./history/iceh_inst.1994-10-12-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.5053201908053
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.379275943159432E-003
  (zap_snow_temperature)zqsn:  -100834072.573794
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   60.7912418572800
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.238645386236358E-002
  (zap_snow_temperature)zqsn:  -67971302.7340275
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.487576787651
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.449142964754804E-003
  (zap_snow_temperature)zqsn:  -9804023.88411850
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.550378264558
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.978759029527132E-006
  (zap_snow_temperature)zqsn:  -30658.1136978082
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.4656462721165
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.499708768051288E-003
  (zap_snow_temperature)zqsn:  -100861645.153804
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   60.6306166597623
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.239970760743360E-002
  (zap_snow_temperature)zqsn:  -68082934.0337984
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.446251740365
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.466528815596703E-003
  (zap_snow_temperature)zqsn:  -9832743.96548112
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.551099748058
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.914510139325735E-006
  (zap_snow_temperature)zqsn:  -30156.6970944196
  
 Finished writing ./history/iceh_inst.1994-10-12-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.6190573163141
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.583434399867445E-003
  (zap_snow_temperature)zqsn:  -100755027.546308
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   60.0490302650525
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.250839679744345E-002
  (zap_snow_temperature)zqsn:  -68487124.9463938
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.443777443281
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.474727945381449E-003
  (zap_snow_temperature)zqsn:  -9834463.55246877
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.551796427515
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.819065403687684E-006
  (zap_snow_temperature)zqsn:  -29672.5188058911
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.7260646237421
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.654910474449523E-003
  (zap_snow_temperature)zqsn:  -100680659.607792
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   59.9586985697738
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.249975098175688E-002
  (zap_snow_temperature)zqsn:  -68549903.6679786
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.439357976909
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.484065287580297E-003
  (zap_snow_temperature)zqsn:  -9837534.99320796
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552398527742
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.747282847968437E-006
  (zap_snow_temperature)zqsn:  -29254.0711902164
  
 Finished writing ./history/iceh_inst.1994-10-12-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.6057393656334
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.703434455895380E-003
  (zap_snow_temperature)zqsn:  -100764283.255672
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   59.8652231471498
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.261953371545200E-002
  (zap_snow_temperature)zqsn:  -68614867.2171938
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.587885735607
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.475471943033319E-003
  (zap_snow_temperature)zqsn:  -9734311.17146816
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.553094872801
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.634508716907064E-006
  (zap_snow_temperature)zqsn:  -28770.1253007728
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.6190846020424
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.725753583815353E-003
  (zap_snow_temperature)zqsn:  -100755008.583273
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   60.2462243892454
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.262853227894803E-002
  (zap_snow_temperature)zqsn:  -68350078.9739622
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.737834106172
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.466529764481250E-003
  (zap_snow_temperature)zqsn:  -9630100.05289263
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.553717950364
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.535452852686601E-006
  (zap_snow_temperature)zqsn:  -28337.0988562720
  
 Finished writing ./history/iceh_inst.1994-10-12-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.1002299025948
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.803040005434788E-003
  (zap_snow_temperature)zqsn:  -100420622.222295
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   61.1968288333103
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.264972214696046E-002
  (zap_snow_temperature)zqsn:  -67689427.8974260
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.079233692594
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.433888033707304E-003
  (zap_snow_temperature)zqsn:  -9392834.16832124
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554471572262
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.380293693739158E-006
  (zap_snow_temperature)zqsn:  -27813.3467096658
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.4419421869980
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.915458401253786E-003
  (zap_snow_temperature)zqsn:  -100183139.018880
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   62.3308745589952
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.261995844257990E-002
  (zap_snow_temperature)zqsn:  -66901288.7989895
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.406728558355
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.402690849128781E-003
  (zap_snow_temperature)zqsn:  -9165231.78651414
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554937645725
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.286672236179889E-006
  (zap_snow_temperature)zqsn:  -27489.4349738945
  
 Finished writing ./history/iceh_inst.1994-10-12-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.96049586549460
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.305371594612434E-003
  (zap_snow_temperature)zqsn:  -106077574.583399
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.9256285360105
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.406419734602998E-003
  (zap_snow_temperature)zqsn:  -99846986.6800434
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   39.3844346941132
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.446597743886317E-003
  (zap_snow_temperature)zqsn:  -82848605.5762852
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   54.2174286337976
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.509001390280401E-003
  (zap_snow_temperature)zqsn:  -72539971.4480834
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.47536048086394
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.366078236225936E-003
  (zap_snow_temperature)zqsn:  -107109713.973009
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.1466685241598
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.995599159975614E-003
  (zap_snow_temperature)zqsn:  -103168268.309079
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.3371983977847
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.553976627422921E-003
  (zap_snow_temperature)zqsn:  -91916173.8575076
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   37.0859023406865
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.976792990627504E-003
  (zap_snow_temperature)zqsn:  -84446039.5912697
  
 Finished writing ./history/iceh_inst.1994-10-12-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.46225456710994
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.366311887512659E-003
  (zap_snow_temperature)zqsn:  -107118822.320950
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.1136807088017
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.996209316184423E-003
  (zap_snow_temperature)zqsn:  -103191194.180997
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.2491754834421
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.555047955947004E-003
  (zap_snow_temperature)zqsn:  -91977348.0225174
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   36.6467575424119
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.945783101049061E-003
  (zap_snow_temperature)zqsn:  -84751236.4431746
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.30266103657852
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.238637532885356E-003
  (zap_snow_temperature)zqsn:  -107229736.632799
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.55358199374946
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.804525790532033E-003
  (zap_snow_temperature)zqsn:  -103580451.585984
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.5313103048659
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.408734213101744E-003
  (zap_snow_temperature)zqsn:  -93171229.9643243
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   34.0761276863832
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.622967839071098E-003
  (zap_snow_temperature)zqsn:  -86537772.7805174
  
 Finished writing ./history/iceh_inst.1994-10-12-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.3262744042726
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.973464056498051E-003
  (zap_snow_temperature)zqsn:  -100263525.814519
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   59.7093578750827
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.283461521362130E-002
  (zap_snow_temperature)zqsn:  -68723190.4639750
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.307742558633
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.490744983203882E-003
  (zap_snow_temperature)zqsn:  -9234025.07660137
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.550458491010
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.742474435404365E-006
  (zap_snow_temperature)zqsn:  -30602.3579178537
  
istep1:     31176    idate:  19941012    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.0468741866007
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.092019505139754E-003
  (zap_snow_temperature)zqsn:  -100457703.377796
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.9801666757342
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.313793275625830E-002
  (zap_snow_temperature)zqsn:  -69229963.7636982
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.243529032449
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.530516528569039E-003
  (zap_snow_temperature)zqsn:  -9278652.19302837
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.549776447423
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.011146833159566E-005
  (zap_snow_temperature)zqsn:  -31076.3645701544
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.88928521094444301E+06   1.57725618931276202E+07
total ice extent(km^2) =    7.37218567061582394E+06   1.85013808092901409E+07
total ice volume (m^3) =    8.15110231636528418E+12   1.77095546830301328E+13
total snw volume (m^3) =    6.70195282922279663E+11   4.49612605556777734E+12
tot kinetic energy (J) =    3.79705935690295859E+13   1.37751085038600812E+14
rms ice speed    (m/s) =        0.09933765720557101       0.12467781934999099
average albedo         =        0.98187541079841401       0.89266971363079195
max ice volume     (m) =       10.03477805736083539       7.65865630327985336
max ice speed    (m/s) =        1.00612649098886475       0.74387885522780528
max strength    (kN/m) =      249.55082965027634145     184.60529384256153662
  
 Finished writing ./history/iceh_inst.1994-10-12-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.9893700296616
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.189078587208487E-003
  (zap_snow_temperature)zqsn:  -100497667.616786
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.6725101804737
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.333477457733224E-002
  (zap_snow_temperature)zqsn:  -69443778.8747744
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.240463942707
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.557489459540727E-003
  (zap_snow_temperature)zqsn:  -9280782.36909781
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.549286717228
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.040036288173094E-005
  (zap_snow_temperature)zqsn:  -31416.7172610011
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.8129228186236
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.417111822655003E-003
  (zap_snow_temperature)zqsn:  -101315274.899513
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   56.1833022427008
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.415359779854050E-002
  (zap_snow_temperature)zqsn:  -71173728.6073678
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.843078690076
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.670004298403291E-003
  (zap_snow_temperature)zqsn:  -9556957.17197130
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.548530208600
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.103180104581728E-005
  (zap_snow_temperature)zqsn:  -31942.4756272899
  
 Finished writing ./history/iceh_inst.1994-10-12-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.8702200240616
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.487837849467219E-003
  (zap_snow_temperature)zqsn:  -101275454.487678
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   56.3474249700285
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.425310544329161E-002
  (zap_snow_temperature)zqsn:  -71059666.5943296
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.783964627838
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.693992704375383E-003
  (zap_snow_temperature)zqsn:  -9598040.26294546
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.548628042352
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.112343792131586E-005
  (zap_snow_temperature)zqsn:  -31874.4831264224
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.9496483168336
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.566312545272556E-003
  (zap_snow_temperature)zqsn:  -101220253.412767
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.788529340971
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.710622051028993E-003
  (zap_snow_temperature)zqsn:  -9594867.87861164
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.548730099873
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.121134117917629E-005
  (zap_snow_temperature)zqsn:  -31803.5551901404
  
 Finished writing ./history/iceh_inst.1994-10-12-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.2091370806837
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.647501635781039E-003
  (zap_snow_temperature)zqsn:  -101039913.911666
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.0641903534347
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.551778300189957E-003
  (zap_snow_temperature)zqsn:  -89325988.9881700
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.996662758670
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.685387295400223E-003
  (zap_snow_temperature)zqsn:  -9450219.31597966
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.548889919223
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.116014368810266E-005
  (zap_snow_temperature)zqsn:  -31692.4839382962
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.4464685775626
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.746453440482249E-003
  (zap_snow_temperature)zqsn:  -100874973.267966
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.239600416278
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.656624610477697E-003
  (zap_snow_temperature)zqsn:  -9281382.50269504
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.549078408520
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.110482672161898E-005
  (zap_snow_temperature)zqsn:  -31561.4876467862
  
 Finished writing ./history/iceh_inst.1994-10-12-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.4327686210185
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.797720408555055E-003
  (zap_snow_temperature)zqsn:  -100884494.463765
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.8372602982374
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.628296193760322E-003
  (zap_snow_temperature)zqsn:  -88788720.8379310
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.411722445982
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.632753399332903E-003
  (zap_snow_temperature)zqsn:  -9161761.13449124
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.549207699107
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.104336871573608E-005
  (zap_snow_temperature)zqsn:  -31471.6332747275
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.6277104030736
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.861342602427071E-003
  (zap_snow_temperature)zqsn:  -100749013.824072
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.696973092342
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.590308947683874E-003
  (zap_snow_temperature)zqsn:  -8963517.64028389
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.549378280089
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.097465977791717E-005
  (zap_snow_temperature)zqsn:  -31353.0829039142
  
 Finished writing ./history/iceh_inst.1994-10-12-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.9249061128175
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.019384870532259E-003
  (zap_snow_temperature)zqsn:  -100542468.749714
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   31.3426296531374
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.778232886134594E-003
  (zap_snow_temperature)zqsn:  -88437499.2436625
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.978886739269
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.567679207510610E-003
  (zap_snow_temperature)zqsn:  -8767593.29394282
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.549593454941
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.094302761951039E-005
  (zap_snow_temperature)zqsn:  -31203.5406847773
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.2395672426790
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.212741121442408E-003
  (zap_snow_temperature)zqsn:  -100323785.557683
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.384294428667
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.519386643661401E-003
  (zap_snow_temperature)zqsn:  -8485843.05796500
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.549783628810
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.091884227404159E-005
  (zap_snow_temperature)zqsn:  -31071.3736493451
  
 Finished writing ./history/iceh_inst.1994-10-12-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.7385864080014
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.492260177486313E-003
  (zap_snow_temperature)zqsn:  -99976977.2181672
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   32.7528141093139
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.008706456267566E-002
  (zap_snow_temperature)zqsn:  -87457449.2503090
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.852358332057
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.470006063580252E-003
  (zap_snow_temperature)zqsn:  -8160548.00638716
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.550129775018
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.082809506131446E-005
  (zap_snow_temperature)zqsn:  -30830.8089579908
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.2311837436386
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.805849283817288E-003
  (zap_snow_temperature)zqsn:  -99634631.9218460
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.381869601615
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.405280968455393E-003
  (zap_snow_temperature)zqsn:  -7792548.26426995
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.550495503228
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.073239587139173E-005
  (zap_snow_temperature)zqsn:  -30576.6351667932
  
 Finished writing ./history/iceh_inst.1994-10-12-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.8745380229240
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.005889241670201E-002
  (zap_snow_temperature)zqsn:  -99187513.5648283
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   34.7988001674837
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.047224966133054E-002
  (zap_snow_temperature)zqsn:  -86035529.8596022
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.877403735339
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.331181530805729E-003
  (zap_snow_temperature)zqsn:  -7448161.95201390
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.550981158934
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.046419718191948E-005
  (zap_snow_temperature)zqsn:  -30239.1141642640
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   16.6057185435699
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.032907550850791E-002
  (zap_snow_temperature)zqsn:  -98679357.7265898
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.379433948408
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.254214021883175E-003
  (zap_snow_temperature)zqsn:  -7099260.99453532
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.551453903426
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.020577839610415E-005
  (zap_snow_temperature)zqsn:  -29910.5661972605
  
 Finished writing ./history/iceh_inst.1994-10-12-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   17.6741489476479
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.072370098056217E-002
  (zap_snow_temperature)zqsn:  -97936819.9643637
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   37.6945690237531
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.074991969968227E-002
  (zap_snow_temperature)zqsn:  -84023028.4198721
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.026142124637
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.159030721535694E-003
  (zap_snow_temperature)zqsn:  -6649811.74621944
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552056531790
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.895999353993116E-006
  (zap_snow_temperature)zqsn:  -29491.7515363597
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   18.8191236790878
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.113871127773253E-002
  (zap_snow_temperature)zqsn:  -97141085.4255075
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.620441960349
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.075285458871140E-003
  (zap_snow_temperature)zqsn:  -6236785.24639646
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.552622981387
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.600446106763932E-006
  (zap_snow_temperature)zqsn:  -29098.0803953383
  
 Finished writing ./history/iceh_inst.1994-10-12-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   20.2062469071765
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.154577265499159E-002
  (zap_snow_temperature)zqsn:  -96177062.5244505
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   41.7795684859424
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.104540799907278E-002
  (zap_snow_temperature)zqsn:  -81184035.4936398
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.281886098870
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.743307089397778E-004
  (zap_snow_temperature)zqsn:  -5777094.79900755
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.553224264242
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.231428828840864E-006
  (zap_snow_temperature)zqsn:  -28680.2008372066
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   21.6982899282166
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.196464162764108E-002
  (zap_snow_temperature)zqsn:  -95140122.4656880
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.905315823871
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.815894881639506E-004
  (zap_snow_temperature)zqsn:  -5343823.60872620
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.553804247858
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.851814744991222E-006
  (zap_snow_temperature)zqsn:  -28277.1238236316
  
 Finished writing ./history/iceh_inst.1994-10-12-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.5891829634454
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.224757113894959E-002
  (zap_snow_temperature)zqsn:  -94520969.6240647
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   45.9619423490959
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.132660800829976E-002
  (zap_snow_temperature)zqsn:  -78277369.3062253
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.208967539137
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.425593104294603E-004
  (zap_snow_temperature)zqsn:  -5132791.73965068
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554032711457
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.740133624870130E-006
  (zap_snow_temperature)zqsn:  -28118.3461914981
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   23.4946014682780
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.255195944616654E-002
  (zap_snow_temperature)zqsn:  -93891721.8715761
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.530569150243
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.991569572198029E-004
  (zap_snow_temperature)zqsn:  -4909285.05196427
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554304618904
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.580318272697398E-006
  (zap_snow_temperature)zqsn:  -27929.3759540970
  
 Finished writing ./history/iceh_inst.1994-10-12-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.0463836333406
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.278028643705240E-002
  (zap_snow_temperature)zqsn:  -93508244.3025009
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   48.3792556020376
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.156196641455397E-002
  (zap_snow_temperature)zqsn:  -76597384.9416959
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.699112850480
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.800511735979401E-004
  (zap_snow_temperature)zqsn:  -4792150.55117337
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554419635345
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.536544380061700E-006
  (zap_snow_temperature)zqsn:  -27849.4418280567
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.6207159722010
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.303238081219422E-002
  (zap_snow_temperature)zqsn:  -93109094.8136397
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554515702582
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.533636330113891E-006
  (zap_snow_temperature)zqsn:  -27782.6770192318
  
 Finished writing ./history/iceh_inst.1994-10-12-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   25.4735003525592
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.339978074444075E-002
  (zap_snow_temperature)zqsn:  -92516426.7249784
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   48.7697429297124
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.162284061063076E-002
  (zap_snow_temperature)zqsn:  -76326004.0587085
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   81.9221261865390
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.660723239540115E-003
  (zap_snow_temperature)zqsn:  -53285760.7428791
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554687783638
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.499436150078401E-006
  (zap_snow_temperature)zqsn:  -27663.0841269292
  
istep1:     31200    idate:  19941013    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.3595333423155
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.378628796614900E-002
  (zap_snow_temperature)zqsn:  -91900651.5177575
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.554861977020
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.460145197028002E-006
  (zap_snow_temperature)zqsn:  -27542.0232108913
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.92862732460137643E+06   1.57597619258657936E+07
total ice extent(km^2) =    7.40210884527357947E+06   1.84908566998480149E+07
total ice volume (m^3) =    8.16664240975201367E+12   1.77062425340593672E+13
total snw volume (m^3) =    6.75776761855468506E+11   4.49436508757554492E+12
tot kinetic energy (J) =    4.43736133873626562E+13   1.39908301681770922E+14
rms ice speed    (m/s) =        0.10727512417626536       0.12566309812276513
average albedo         =        0.91091092624049630       0.91593020996760266
max ice volume     (m) =       10.11230859514309444       7.61812829865169139
max ice speed    (m/s) =        1.21525955507538130       0.73818739163496316
max strength    (kN/m) =      254.59979251736012884     183.07779248100655423
  
 Finished writing ./history/iceh_inst.1994-10-13-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   28.4535136747152
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.408607701515449E-002
  (zap_snow_temperature)zqsn:  -90445377.0663464
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   49.4874214042394
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.128990101408184E-002
  (zap_snow_temperature)zqsn:  -75827231.8724817
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   81.3582980485367
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.491811208933297E-003
  (zap_snow_temperature)zqsn:  -53677610.0222280
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.555327108348
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.074491117495827E-006
  (zap_snow_temperature)zqsn:  -27218.7662405813
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.555930392624
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.877933653638234E-006
  (zap_snow_temperature)zqsn:  -26799.4957338827
  
 Finished writing ./history/iceh_inst.1994-10-13-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.7240393866042
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.297465090614433E-003
  (zap_snow_temperature)zqsn:  -99292107.1070978
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   48.4255048214075
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.104122623058110E-002
  (zap_snow_temperature)zqsn:  -76565242.6592182
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   77.6079454965791
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.457239511386000E-003
  (zap_snow_temperature)zqsn:  -56284030.0387875
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.556287959113
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.800001796742642E-006
  (zap_snow_temperature)zqsn:  -26550.9941755675
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.556656812786
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.650184489112309E-006
  (zap_snow_temperature)zqsn:  -26294.6482500065
  
 Finished writing ./history/iceh_inst.1994-10-13-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   16.2398333544406
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.488856410811671E-003
  (zap_snow_temperature)zqsn:  -98933640.6153309
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   47.7290238714382
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.088007337620385E-002
  (zap_snow_temperature)zqsn:  -77049282.9898279
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   75.9249218747815
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.422999497316242E-003
  (zap_snow_temperature)zqsn:  -57453697.7954643
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.556874591461
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.632445256646578E-006
  (zap_snow_temperature)zqsn:  -26143.2964266953
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.557111400375
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.611105650421106E-006
  (zap_snow_temperature)zqsn:  -25978.7189671251
  
 Finished writing ./history/iceh_inst.1994-10-13-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  2.369097270812120E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.710603949744319E-006
  (zap_snow_temperature)zqsn:  -110203535.247787
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.557220292860
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.781557934749595E-006
  (zap_snow_temperature)zqsn:  -25903.0408682614
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.557620971102
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.890161699297095E-006
  (zap_snow_temperature)zqsn:  -25624.5775037069
  
 Finished writing ./history/iceh_inst.1994-10-13-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.557761009540
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.065370996077038E-006
  (zap_snow_temperature)zqsn:  -25527.2535896888
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.557940099200
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.237265970826403E-006
  (zap_snow_temperature)zqsn:  -25402.7898582387
  
 Finished writing ./history/iceh_inst.1994-10-13-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.558194661482
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.437424310405622E-006
  (zap_snow_temperature)zqsn:  -25225.8741633574
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.558448309651
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.644862925960170E-006
  (zap_snow_temperature)zqsn:  -25049.5937589478
  
 Finished writing ./history/iceh_inst.1994-10-13-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.558831060910
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.699800009813120E-006
  (zap_snow_temperature)zqsn:  -24783.5892884970
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.559159209532
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.770255134072757E-006
  (zap_snow_temperature)zqsn:  -24555.5325591210
  
 Finished writing ./history/iceh_inst.1994-10-13-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.559469616221
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.749912856133342E-006
  (zap_snow_temperature)zqsn:  -24339.8061184900
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.559732895393
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.740675671229191E-006
  (zap_snow_temperature)zqsn:  -24156.8323599044
  
 Finished writing ./history/iceh_inst.1994-10-13-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.559950500148
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.784764171041647E-006
  (zap_snow_temperature)zqsn:  -24005.6014071361
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560137804718
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.837060380153584E-006
  (zap_snow_temperature)zqsn:  -23875.4284774115
  
 Finished writing ./history/iceh_inst.1994-10-13-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560295822587
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.804711702538385E-006
  (zap_snow_temperature)zqsn:  -23765.6092182916
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560430781015
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.778533014655253E-006
  (zap_snow_temperature)zqsn:  -23671.8158102517
  
 Finished writing ./history/iceh_inst.1994-10-13-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560542364295
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.943857444513483E-006
  (zap_snow_temperature)zqsn:  -23594.2676619354
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560651120849
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.773561641829387E-006
  (zap_snow_temperature)zqsn:  -23518.6840327031
  
 Finished writing ./history/iceh_inst.1994-10-13-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560799517152
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.299611176722798E-006
  (zap_snow_temperature)zqsn:  -23415.5515694830
  
istep1:     31224    idate:  19941013    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560897287858
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.294390760450495E-006
  (zap_snow_temperature)zqsn:  -23347.6028845266
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.95694212796536926E+06   1.57444245391422063E+07
total ice extent(km^2) =    7.43041018850888871E+06   1.84710473223233521E+07
total ice volume (m^3) =    8.18183885356359082E+12   1.77063938823470078E+13
total snw volume (m^3) =    6.81823631524322144E+11   4.49096050789782129E+12
tot kinetic energy (J) =    5.54709895537234219E+13   1.39634436309111406E+14
rms ice speed    (m/s) =        0.11981783777090749       0.12554353583078900
average albedo         =        0.98257596077097242       0.88466665126324284
max ice volume     (m) =       10.25028334241943462       7.60635037778447032
max ice speed    (m/s) =        1.35219855561513302       0.73534385929295998
max strength    (kN/m) =      264.98640122839822197     180.06616875692031954
  
 Finished writing ./history/iceh_inst.1994-10-13-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560952129391
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.567045160629619E-006
  (zap_snow_temperature)zqsn:  -23309.4891157969
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.560984010263
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.259348831035961E-006
  (zap_snow_temperature)zqsn:  -23287.3325476485
  
 Finished writing ./history/iceh_inst.1994-10-13-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561002880588
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.311868332888149E-006
  (zap_snow_temperature)zqsn:  -23274.2180489064
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561020332198
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.364215531131673E-006
  (zap_snow_temperature)zqsn:  -23262.0895293047
  
 Finished writing ./history/iceh_inst.1994-10-13-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561035659257
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.415041888482206E-006
  (zap_snow_temperature)zqsn:  -23251.4375296435
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561049501540
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.466393267386526E-006
  (zap_snow_temperature)zqsn:  -23241.8174197968
  
 Finished writing ./history/iceh_inst.1994-10-13-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561061069905
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.540132589575970E-006
  (zap_snow_temperature)zqsn:  -23233.7776377148
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561072307691
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.613777540941355E-006
  (zap_snow_temperature)zqsn:  -23225.9676011584
  
 Finished writing ./history/iceh_inst.1994-10-13-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561084176833
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.817046384400352E-006
  (zap_snow_temperature)zqsn:  -23217.7187843814
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.476191286592
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.181403131700283E-005
  (zap_snow_temperature)zqsn:  -82216.5796446175
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561095977680
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.026958285790182E-006
  (zap_snow_temperature)zqsn:  -23209.5174321657
  
 Finished writing ./history/iceh_inst.1994-10-13-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731311
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.090451294276697E-005
  (zap_snow_temperature)zqsn:  -73627.0127537607
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434510
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.210087717622758E-006
  (zap_snow_temperature)zqsn:  -23204.3350845647
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731475
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.123156612297877E-005
  (zap_snow_temperature)zqsn:  -73627.0126398506
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434516
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.396343540447715E-006
  (zap_snow_temperature)zqsn:  -23204.3350802483
  
 Finished writing ./history/iceh_inst.1994-10-13-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731657
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.149167863209888E-005
  (zap_snow_temperature)zqsn:  -73627.0125129715
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434530
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.544476850013978E-006
  (zap_snow_temperature)zqsn:  -23204.3350702952
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731824
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.175660659537963E-005
  (zap_snow_temperature)zqsn:  -73627.0123971647
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434542
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.695352546244057E-006
  (zap_snow_temperature)zqsn:  -23204.3350618900
  
 Finished writing ./history/iceh_inst.1994-10-13-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731912
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.220379827671865E-005
  (zap_snow_temperature)zqsn:  -73627.0123355625
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434534
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.950026888170325E-006
  (zap_snow_temperature)zqsn:  -23204.3350674867
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731984
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.267727164224071E-005
  (zap_snow_temperature)zqsn:  -73627.0122860292
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434523
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.219668571202242E-006
  (zap_snow_temperature)zqsn:  -23204.3350750951
  
 Finished writing ./history/iceh_inst.1994-10-13-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731979
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.356513220777677E-005
  (zap_snow_temperature)zqsn:  -73627.0122894606
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434492
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.725302534519173E-006
  (zap_snow_temperature)zqsn:  -23204.3350970834
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731958
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.457269856268435E-005
  (zap_snow_temperature)zqsn:  -73627.0123036692
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434457
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.299108590045804E-006
  (zap_snow_temperature)zqsn:  -23204.3351210870
  
 Finished writing ./history/iceh_inst.1994-10-13-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731918
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.588245750869698E-005
  (zap_snow_temperature)zqsn:  -73627.0123316672
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434419
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.045012429911732E-006
  (zap_snow_temperature)zqsn:  -23204.3351478025
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731862
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.744003413738689E-005
  (zap_snow_temperature)zqsn:  -73627.0123708355
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434377
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.932047705419983E-006
  (zap_snow_temperature)zqsn:  -23204.3351767143
  
 Finished writing ./history/iceh_inst.1994-10-13-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731923
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.825754877208567E-005
  (zap_snow_temperature)zqsn:  -73627.0123279057
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434376
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.039761987104441E-005
  (zap_snow_temperature)zqsn:  -23204.3351776615
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550731979
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.915165257864591E-005
  (zap_snow_temperature)zqsn:  -73627.0122890062
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434375
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.090680934278301E-005
  (zap_snow_temperature)zqsn:  -23204.3351784019
  
 Finished writing ./history/iceh_inst.1994-10-13-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732101
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.911761457463087E-005
  (zap_snow_temperature)zqsn:  -73627.0122041461
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434397
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.088742480575734E-005
  (zap_snow_temperature)zqsn:  -23204.3351628593
  
istep1:     31248    idate:  19941014    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732210
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.908005755553168E-005
  (zap_snow_temperature)zqsn:  -73627.0121289020
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434417
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.086603619951396E-005
  (zap_snow_temperature)zqsn:  -23204.3351492068
                                             Arctic                 Antarctic
total ice area  (km^2) =    6.98130602693723980E+06   1.57240310136784408E+07
total ice extent(km^2) =    7.45357080654048361E+06   1.84534991683259271E+07
total ice volume (m^3) =    8.19725292861539453E+12   1.77117842718303984E+13
total snw volume (m^3) =    6.89226506513420410E+11   4.49056550284356348E+12
tot kinetic energy (J) =    7.36410158091169531E+13   1.66423797587362937E+14
rms ice speed    (m/s) =        0.13790597362975357       0.13703983595135269
average albedo         =        0.91261963116160183       0.91931058809687316
max ice volume     (m) =       10.39414035284185012       7.58092073358572094
max ice speed    (m/s) =        1.32143978624446801       0.70275786089790004
max strength    (kN/m) =      275.00198802966895073     178.92409838934059962
  
 Finished writing ./history/iceh_inst.1994-10-14-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732396
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.860247274114203E-005
  (zap_snow_temperature)zqsn:  -73627.0119992693
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434464
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.059405306779346E-005
  (zap_snow_temperature)zqsn:  -23204.3351162190
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732574
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.813899537109256E-005
  (zap_snow_temperature)zqsn:  -73627.0118755380
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434510
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.033010408311079E-005
  (zap_snow_temperature)zqsn:  -23204.3350839891
  
 Finished writing ./history/iceh_inst.1994-10-14-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732750
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.763904907082150E-005
  (zap_snow_temperature)zqsn:  -73627.0117531498
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434558
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.004538615019329E-005
  (zap_snow_temperature)zqsn:  -23204.3350511583
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732913
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.705216890978437E-005
  (zap_snow_temperature)zqsn:  -73627.0116402465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434602
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.711159640767511E-006
  (zap_snow_temperature)zqsn:  -23204.3350204515
  
 Finished writing ./history/iceh_inst.1994-10-14-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733046
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.665220691955402E-005
  (zap_snow_temperature)zqsn:  -73627.0115475505
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434638
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.483382475054844E-006
  (zap_snow_temperature)zqsn:  -23204.3349955362
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733170
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.626408347262287E-005
  (zap_snow_temperature)zqsn:  -73627.0114614935
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434672
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.262347324245908E-006
  (zap_snow_temperature)zqsn:  -23204.3349719124
  
 Finished writing ./history/iceh_inst.1994-10-14-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733249
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.617418606492186E-005
  (zap_snow_temperature)zqsn:  -73627.0114069273
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434691
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.211151018595631E-006
  (zap_snow_temperature)zqsn:  -23204.3349582717
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733322
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.608492930078011E-005
  (zap_snow_temperature)zqsn:  -73627.0113561055
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434710
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.160319557334204E-006
  (zap_snow_temperature)zqsn:  -23204.3349452864
  
 Finished writing ./history/iceh_inst.1994-10-14-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733363
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.628997633588868E-005
  (zap_snow_temperature)zqsn:  -73627.0113273089
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434719
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.277093237271425E-006
  (zap_snow_temperature)zqsn:  -23204.3349391370
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733391
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.649165605833284E-005
  (zap_snow_temperature)zqsn:  -73627.0113081433
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434723
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.391949242582904E-006
  (zap_snow_temperature)zqsn:  -23204.3349358856
  
 Finished writing ./history/iceh_inst.1994-10-14-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733379
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.693176958460266E-005
  (zap_snow_temperature)zqsn:  -73627.0113166066
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434715
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.642592592495065E-006
  (zap_snow_temperature)zqsn:  -23204.3349415753
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733362
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.738905726172364E-005
  (zap_snow_temperature)zqsn:  -73627.0113278063
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434706
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.903016570299288E-006
  (zap_snow_temperature)zqsn:  -23204.3349476836
  
 Finished writing ./history/iceh_inst.1994-10-14-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733318
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.828137748011360E-005
  (zap_snow_temperature)zqsn:  -73627.0113588167
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434688
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.041119029104822E-005
  (zap_snow_temperature)zqsn:  -23204.3349602223
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733215
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.926283022202286E-005
  (zap_snow_temperature)zqsn:  -73627.0114304114
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434651
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.097012472012893E-005
  (zap_snow_temperature)zqsn:  -23204.3349864211
  
 Finished writing ./history/iceh_inst.1994-10-14-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733200
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.001848425985990E-005
  (zap_snow_temperature)zqsn:  -73627.0114404953
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434645
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.140046745568498E-005
  (zap_snow_temperature)zqsn:  -23204.3349907504
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733182
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.083226349181499E-005
  (zap_snow_temperature)zqsn:  -73627.0114531630
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434638
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.186391231693544E-005
  (zap_snow_temperature)zqsn:  -23204.3349956324
  
 Finished writing ./history/iceh_inst.1994-10-14-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733211
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.085538271960128E-005
  (zap_snow_temperature)zqsn:  -73627.0114326697
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434648
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.187707864858448E-005
  (zap_snow_temperature)zqsn:  -23204.3349886100
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733234
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.087360659418445E-005
  (zap_snow_temperature)zqsn:  -73627.0114169308
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434656
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.188745709103427E-005
  (zap_snow_temperature)zqsn:  -23204.3349829774
  
 Finished writing ./history/iceh_inst.1994-10-14-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733151
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.229942446417942E-005
  (zap_snow_temperature)zqsn:  -73627.0114743846
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434627
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.269945614304417E-005
  (zap_snow_temperature)zqsn:  -23204.3350028236
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733060
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.393944760822679E-005
  (zap_snow_temperature)zqsn:  -73627.0115381899
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434596
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.363344446383846E-005
  (zap_snow_temperature)zqsn:  -23204.3350245986
  
 Finished writing ./history/iceh_inst.1994-10-14-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550733000
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.482788174502518E-005
  (zap_snow_temperature)zqsn:  -73627.0115799296
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434576
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.413940507225738E-005
  (zap_snow_temperature)zqsn:  -23204.3350386875
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732935
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.577203497565749E-005
  (zap_snow_temperature)zqsn:  -73627.0116247984
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434554
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.467709753961889E-005
  (zap_snow_temperature)zqsn:  -23204.3350539134
  
 Finished writing ./history/iceh_inst.1994-10-14-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732867
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.719674437937072E-005
  (zap_snow_temperature)zqsn:  -73627.0116723618
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434530
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.548846532354309E-005
  (zap_snow_temperature)zqsn:  -23204.3350701901
  
istep1:     31272    idate:  19941014    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732795
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.878674704753910E-005
  (zap_snow_temperature)zqsn:  -73627.0117219073
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434506
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.639396713188351E-005
  (zap_snow_temperature)zqsn:  -23204.3350872057
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.00293724864372797E+06   1.57130423432788700E+07
total ice extent(km^2) =    7.47962570146576688E+06   1.84346593861754797E+07
total ice volume (m^3) =    8.21297710633074219E+12   1.77160139688759492E+13
total snw volume (m^3) =    6.96400792552702881E+11   4.49239576852639648E+12
tot kinetic energy (J) =    8.19804347051779687E+13   1.63672909554546812E+14
rms ice speed    (m/s) =        0.14534768646322208       0.13588533956535476
average albedo         =        0.98283132371663762       0.88565333087728648
max ice volume     (m) =       10.63209285442508190       7.56695605067789057
max ice speed    (m/s) =        0.99848421319328251       0.75884192917523252
max strength    (kN/m) =      284.86873614305056890     173.79494082676788480
  
 Finished writing ./history/iceh_inst.1994-10-14-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732767
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.959915983491353E-005
  (zap_snow_temperature)zqsn:  -73627.0117412989
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434496
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.685663380724112E-005
  (zap_snow_temperature)zqsn:  -23204.3350938897
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732733
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.047937987795865E-005
  (zap_snow_temperature)zqsn:  -73627.0117653961
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434484
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.735791651401673E-005
  (zap_snow_temperature)zqsn:  -23204.3351023852
  
 Finished writing ./history/iceh_inst.1994-10-14-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550732759
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.939542991600512E-005
  (zap_snow_temperature)zqsn:  -73627.0117472879
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103434492
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.674061022325968E-005
  (zap_snow_temperature)zqsn:  -23204.3350964260
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550720748
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.837893568174072E-005
  (zap_snow_temperature)zqsn:  -73627.0200948430
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103417978
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.616172593049426E-005
  (zap_snow_temperature)zqsn:  -23204.3465733214
  
 Finished writing ./history/iceh_inst.1994-10-14-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550692769
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.727392424077057E-005
  (zap_snow_temperature)zqsn:  -73627.0395391812
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103353155
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.553245100050949E-005
  (zap_snow_temperature)zqsn:  -23204.3916242381
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550668028
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.627550031593877E-005
  (zap_snow_temperature)zqsn:  -73627.0567337484
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103294836
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.496387300348041E-005
  (zap_snow_temperature)zqsn:  -23204.4321549017
  
 Finished writing ./history/iceh_inst.1994-10-14-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550644678
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.574217791796059E-005
  (zap_snow_temperature)zqsn:  -73627.0729616585
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103240196
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.466016715078667E-005
  (zap_snow_temperature)zqsn:  -23204.4701283195
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   18.4783829519235
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.596301958109337E-003
  (zap_snow_temperature)zqsn:  -97377893.4160722
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550619962
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.522915597967540E-005
  (zap_snow_temperature)zqsn:  -73627.0901384539
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103176280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.436802536987586E-005
  (zap_snow_temperature)zqsn:  -23204.5145490267
  
 Finished writing ./history/iceh_inst.1994-10-14-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550682452
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.551944571796042E-005
  (zap_snow_temperature)zqsn:  -73627.0467092926
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561103121475
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.453337803519129E-005
  (zap_snow_temperature)zqsn:  -23204.5526373719
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.6806562844923
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.225348135318757E-002
  (zap_snow_temperature)zqsn:  -99322257.4954036
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.488550632788
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.144164466876100E-005
  (zap_snow_temperature)zqsn:  -73627.0812251440
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.561102946086
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.790616845070240E-005
  (zap_snow_temperature)zqsn:  -23204.6745294563
  
 Finished writing ./history/iceh_inst.1994-10-14-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.99957095203557
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.593804844482179E-002
  (zap_snow_temperature)zqsn:  -103270498.179754
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.594361657956
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.570231900201316E-003
  (zap_snow_temperature)zqsn:  -8339850.53495368
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   153.143990199848
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.059783187200280E-003
  (zap_snow_temperature)zqsn:  -3787989.69090951
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.6199839891351
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.376520137463313E-003
  (zap_snow_temperature)zqsn:  -102144343.527231
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   137.403104702542
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.228441121884241E-003
  (zap_snow_temperature)zqsn:  -14727590.2938271
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.449783965504
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.818404741623480E-003
  (zap_snow_temperature)zqsn:  -7050369.13965434
  
 Finished writing ./history/iceh_inst.1994-10-14-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.9895948161290
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.957627774215862E-002
  (zap_snow_temperature)zqsn:  -102582451.394687
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.73914638754031
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.666369964771155E-003
  (zap_snow_temperature)zqsn:  -103451488.043587
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   135.942258265578
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.033115764233354E-003
  (zap_snow_temperature)zqsn:  -15742849.3505886
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.566264430572
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.713306973126675E-003
  (zap_snow_temperature)zqsn:  -7664397.54604115
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.6599659257106
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.476864318036896E-003
  (zap_snow_temperature)zqsn:  -100726596.880950
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   135.698672934710
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.601551537763047E-003
  (zap_snow_temperature)zqsn:  -15912136.2838352
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.345355135527
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.324663040104362E-003
  (zap_snow_temperature)zqsn:  -7817925.08791128
  
 Finished writing ./history/iceh_inst.1994-10-14-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.7239032514843
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.420392560616198E-002
  (zap_snow_temperature)zqsn:  -101377141.718283
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   134.132597724760
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.601103058036555E-003
  (zap_snow_temperature)zqsn:  -17000527.2332465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.435961148594
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.429855929792921E-003
  (zap_snow_temperature)zqsn:  -8449935.72095010
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.89776582568612
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.549624674758125E-002
  (zap_snow_temperature)zqsn:  -105426190.706465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   138.132081862676
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.923489175989564E-003
  (zap_snow_temperature)zqsn:  -14220965.7470774
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.540169261977
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.561768076238662E-003
  (zap_snow_temperature)zqsn:  -6987553.16631153
  
 Finished writing ./history/iceh_inst.1994-10-14-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.93995373018445
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.198825267213218E-003
  (zap_snow_temperature)zqsn:  -103311930.956596
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   136.306598994914
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.340293927889667E-003
  (zap_snow_temperature)zqsn:  -15489639.8305149
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.542922698234
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.054793350774738E-003
  (zap_snow_temperature)zqsn:  -7680619.58318105
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.17380246052004
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.356360336129260E-002
  (zap_snow_temperature)zqsn:  -103844390.765988
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   138.924017936980
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.262708109281072E-003
  (zap_snow_temperature)zqsn:  -13670586.0141578
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.913440019947
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.825993969342893E-003
  (zap_snow_temperature)zqsn:  -6728137.45493742
  
 Finished writing ./history/iceh_inst.1994-10-14-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   138.205853232589
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.901402811237739E-003
  (zap_snow_temperature)zqsn:  -14169696.1204153
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.508874415996
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.506011512250390E-003
  (zap_snow_temperature)zqsn:  -7009302.45837117
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.26314234299111
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.865451994704168E-002
  (zap_snow_temperature)zqsn:  -105867241.334468
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   140.619553859538
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.354816516087784E-003
  (zap_snow_temperature)zqsn:  -12492222.4586981
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.749054750295
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.854558081810369E-003
  (zap_snow_temperature)zqsn:  -6147401.92964026
  
 Finished writing ./history/iceh_inst.1994-10-14-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   138.581264803254
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.153151874077151E-002
  (zap_snow_temperature)zqsn:  -13908792.5870344
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.621741852955
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.113072775142911E-002
  (zap_snow_temperature)zqsn:  -6930861.84703338
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.37260601156059
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.347168109510811E-003
  (zap_snow_temperature)zqsn:  -104401206.274086
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.75407809518793
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.376972523563252E-002
  (zap_snow_temperature)zqsn:  -105526050.805406
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   139.232907321783
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.240095294723035E-002
  (zap_snow_temperature)zqsn:  -13455914.0695071
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.924419773347
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.196545894169557E-002
  (zap_snow_temperature)zqsn:  -6720506.74591942
  
 Finished writing ./history/iceh_inst.1994-10-14-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   136.729170326320
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.574842864889401E-002
  (zap_snow_temperature)zqsn:  -15195961.2066142
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.523655545663
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.553902718243767E-002
  (zap_snow_temperature)zqsn:  -7694009.86887507
  
istep1:     31296    idate:  19941015    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   139.374987669710
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.542679974646041E-002
  (zap_snow_temperature)zqsn:  -13357171.0693052
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.923186834767
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.498158304605477E-002
  (zap_snow_temperature)zqsn:  -6721363.61357344
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.03321673455128446E+06   1.56931379974759240E+07
total ice extent(km^2) =    7.51599404159017187E+06   1.84139388398898207E+07
total ice volume (m^3) =    8.23018960927816797E+12   1.77151273227167031E+13
total snw volume (m^3) =    7.03832910439220947E+11   4.49265198309049609E+12
tot kinetic energy (J) =    9.07372159445611562E+13   1.67096608871285625E+14
rms ice speed    (m/s) =        0.15273413249431522       0.13730202553285484
average albedo         =        0.91794176157258822       0.91858156576620531
max ice volume     (m) =       10.75497424557860171       7.55709799773394320
max ice speed    (m/s) =        0.95484395230829755       0.75978282015669452
max strength    (kN/m) =      288.33932402741095302     172.16467366732615574
  
 Finished writing ./history/iceh_inst.1994-10-15-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.81583289049648
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.028022062388829E-002
  (zap_snow_temperature)zqsn:  -107568072.457763
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.704607014932
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.888897774159206E-002
  (zap_snow_temperature)zqsn:  -7568252.21676235
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   64.0482146926985
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.365865846248611E-002
  (zap_snow_temperature)zqsn:  -65707771.7528684
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.734262404811
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.266272334895065E-002
  (zap_snow_temperature)zqsn:  -8242622.31390439
  
 Finished writing ./history/iceh_inst.1994-10-15-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.209989368399
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.469951711813967E-002
  (zap_snow_temperature)zqsn:  -8606981.58874981
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.97793620660099
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.495750914801832E-002
  (zap_snow_temperature)zqsn:  -107455413.895136
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.5391726554863
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.033231179825048E-002
  (zap_snow_temperature)zqsn:  -66061545.7878901
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.250950876193
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.514233770764451E-002
  (zap_snow_temperature)zqsn:  -7883534.16006321
  
 Finished writing ./history/iceh_inst.1994-10-15-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.050043214278
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.080595232229876E-002
  (zap_snow_temperature)zqsn:  -8718140.96694102
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   62.6338846778081
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.202175310059625E-002
  (zap_snow_temperature)zqsn:  -66690702.8266169
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.650935345801
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.513813215276076E-002
  (zap_snow_temperature)zqsn:  -8995512.95337491
  
 Finished writing ./history/iceh_inst.1994-10-15-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.142208613731
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.402499586935358E-002
  (zap_snow_temperature)zqsn:  -10044047.8576290
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   59.0498396103121
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.981741823869028E-002
  (zap_snow_temperature)zqsn:  -69181542.4676253
  
 Finished writing ./history/iceh_inst.1994-10-15-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.70595101967852
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.302577580129593E-002
  (zap_snow_temperature)zqsn:  -109034398.160344
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   64.2974458319219
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.178676967186394
  (zap_snow_temperature)zqsn:  -65534561.0957309
  
 Finished writing ./history/iceh_inst.1994-10-15-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.10690870328890
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.791845951471754E-002
  (zap_snow_temperature)zqsn:  -109450720.589388
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   20.2030453553472
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.873040026382188E-002
  (zap_snow_temperature)zqsn:  -96179287.5389408
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   42.4138098072940
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.314302456663884
  (zap_snow_temperature)zqsn:  -80743250.4601268
  
 Finished writing ./history/iceh_inst.1994-10-15-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.25483919247873
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.351055757804983E-003
  (zap_snow_temperature)zqsn:  -109347911.858011
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   53.7559168869785
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.354047064130508
  (zap_snow_temperature)zqsn:  -72860712.8818877
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.59872595774078
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.993291234087031E-002
  (zap_snow_temperature)zqsn:  -109108917.433889
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   37.6642665047301
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.862571322184141E-002
  (zap_snow_temperature)zqsn:  -84044088.0645427
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   109.418850035132
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.146438526113163
  (zap_snow_temperature)zqsn:  -34176087.6025839
  
 Finished writing ./history/iceh_inst.1994-10-15-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.09512789985159
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.395349269285866E-002
  (zap_snow_temperature)zqsn:  -108068948.012161
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   122.520574735110
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.943117674762447E-002
  (zap_snow_temperature)zqsn:  -25070650.9705932
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.30711562552757
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.945908572465067E-003
  (zap_snow_temperature)zqsn:  -106531660.782571
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.55052069375179
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.295284225063374E-002
  (zap_snow_temperature)zqsn:  -107752459.128256
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   46.3532982659826
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.111220553310790E-002
  (zap_snow_temperature)zqsn:  -78005384.7711075
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   107.347700854584
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.852046061509238E-002
  (zap_snow_temperature)zqsn:  -35615494.8600815
  
 Finished writing ./history/iceh_inst.1994-10-15-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.84699135057437
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.236166141773165E-002
  (zap_snow_temperature)zqsn:  -107546417.951178
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   81.4582218892952
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.474926042775459E-002
  (zap_snow_temperature)zqsn:  -53608164.9513776
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   111.079455530909
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.789205745045504E-002
  (zap_snow_temperature)zqsn:  -33021999.9951291
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.75703572396643
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.239141136310641E-003
  (zap_snow_temperature)zqsn:  -106913955.312558
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.93959710924678
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.510375990167150E-002
  (zap_snow_temperature)zqsn:  -108177038.801016
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.63748460072427
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.841378912614629E-002
  (zap_snow_temperature)zqsn:  -105607080.952189
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.3472137501317
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.919986687209432E-002
  (zap_snow_temperature)zqsn:  -58550173.3879335
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   104.842976964165
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.370250150142692E-002
  (zap_snow_temperature)zqsn:  -37356227.8694449
  
 Finished writing ./history/iceh_inst.1994-10-15-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.02974730228642
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.956217957164524E-003
  (zap_snow_temperature)zqsn:  -103944506.219857
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.63393036273631
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.533892938332374E-002
  (zap_snow_temperature)zqsn:  -105609551.076506
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.71526906829358
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.813755250650766E-002
  (zap_snow_temperature)zqsn:  -104163062.302917
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   85.2867398580946
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.974657284790954E-002
  (zap_snow_temperature)zqsn:  -50947421.5334214
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   114.151623309915
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.359561623788553E-002
  (zap_snow_temperature)zqsn:  -30886904.8320751
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   114.708504998358
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.870360290765442E-002
  (zap_snow_temperature)zqsn:  -30499883.1962413
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   135.094258804630
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.130355443687993E-002
  (zap_snow_temperature)zqsn:  -16332192.0159580
  
 Finished writing ./history/iceh_inst.1994-10-15-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.79537906357825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.504696339706152E-003
  (zap_snow_temperature)zqsn:  -104107387.458394
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.85386706445272
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.129367708547559E-002
  (zap_snow_temperature)zqsn:  -106151679.467547
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.52304398381618
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.495485782578803E-002
  (zap_snow_temperature)zqsn:  -104991634.892127
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   108.079722253828
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.460921496726030E-002
  (zap_snow_temperature)zqsn:  -35106754.6280347
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   130.505275681036
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.984250486862155E-002
  (zap_snow_temperature)zqsn:  -19521443.5071933
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.12563761517489
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.352322056289677E-003
  (zap_snow_temperature)zqsn:  -104572844.370206
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.06023964363723
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.983718646457864E-002
  (zap_snow_temperature)zqsn:  -104618294.652465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   80.3129194608334
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.521307571317161E-002
  (zap_snow_temperature)zqsn:  -54404127.2331100
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   109.064462593456
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.464252215855346E-002
  (zap_snow_temperature)zqsn:  -34422379.7867997
  
 Finished writing ./history/iceh_inst.1994-10-15-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.29983330756111
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.430876198637748E-003
  (zap_snow_temperature)zqsn:  -105841741.847911
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.36022796670771
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.404198936060367E-002
  (zap_snow_temperature)zqsn:  -108579688.767697
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   70.2723799872316
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.478130033784018E-002
  (zap_snow_temperature)zqsn:  -61382101.3564738
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   99.7643761019402
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.647718908328265E-002
  (zap_snow_temperature)zqsn:  -40885753.8966736
  
istep1:     31320    idate:  19941015    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.98325485062905
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.015840939421038E-003
  (zap_snow_temperature)zqsn:  -108146697.543910
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.31291291923795
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.768938323376877E-002
  (zap_snow_temperature)zqsn:  -108612571.779388
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.87133577906203
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.920004996261278E-003
  (zap_snow_temperature)zqsn:  -108919459.060267
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   42.9771031654685
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.613758289791112E-002
  (zap_snow_temperature)zqsn:  -80351772.8420627
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.8985249222563
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.103962848403634
  (zap_snow_temperature)zqsn:  -61641923.1495303
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.06604716540949978E+06   1.56716692043134794E+07
total ice extent(km^2) =    7.54410724441761617E+06   1.83931667401551791E+07
total ice volume (m^3) =    8.24746992287944434E+12   1.77118271661559961E+13
total snw volume (m^3) =    7.10663097931149780E+11   4.49630812025579297E+12
tot kinetic energy (J) =    8.55231128837099219E+13   1.48606154581693281E+14
rms ice speed    (m/s) =        0.14810867052762147       0.12948927985239955
average albedo         =        0.98344745015119983       0.89430425874566732
max ice volume     (m) =       10.77131246257409991       7.54721878380546407
max ice speed    (m/s) =        0.82556053101284199       0.70282722449878565
max strength    (kN/m) =      288.77645148753242665     170.90895375396561917
  
 Finished writing ./history/iceh_inst.1994-10-15-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.45135267964686
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.952096210856538E-003
  (zap_snow_temperature)zqsn:  -108516358.914699
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.97917069776763
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.798058901440146E-002
  (zap_snow_temperature)zqsn:  -108844515.948465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.63820776777081
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.319089989207958E-002
  (zap_snow_temperature)zqsn:  -108386498.365555
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   37.9855584823405
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.048253672638651E-002
  (zap_snow_temperature)zqsn:  -83820796.5659430
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   63.3883408942288
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.120094829351389
  (zap_snow_temperature)zqsn:  -66166370.8453289
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.12853722110012
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.893859303409858E-003
  (zap_snow_temperature)zqsn:  -108740709.202080
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.79917540283865
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.838994898486694E-002
  (zap_snow_temperature)zqsn:  -108969609.078535
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.39908516167999
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.350557615570284E-002
  (zap_snow_temperature)zqsn:  -108552683.794336
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   35.0621132613803
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.371556215701794E-002
  (zap_snow_temperature)zqsn:  -85852532.5256059
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   59.3881809153577
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.131957773537325
  (zap_snow_temperature)zqsn:  -68946402.0274447
  
 Finished writing ./history/iceh_inst.1994-10-15-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.37004109540855
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.702652183792975E-003
  (zap_snow_temperature)zqsn:  -108572868.839513
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.14667213828508
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.858411066325521E-002
  (zap_snow_temperature)zqsn:  -108728105.797335
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.86319116132870
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.363887997677760E-002
  (zap_snow_temperature)zqsn:  -108230139.406700
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.0596790427971
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.995167411798888E-002
  (zap_snow_temperature)zqsn:  -82379324.2588368
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   65.9946312465429
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.116096738213817
  (zap_snow_temperature)zqsn:  -64355051.1762776
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.62980314692233
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.187121480416095E-003
  (zap_snow_temperature)zqsn:  -109087319.408952
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.61580065487706
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.171408553263908E-002
  (zap_snow_temperature)zqsn:  -109097050.860874
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.15874155437824
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.623607452280474E-003
  (zap_snow_temperature)zqsn:  -108719717.794538
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   31.8642890046517
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.555861287593115E-002
  (zap_snow_temperature)zqsn:  -88074956.4275472
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   54.9421223157449
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.056639309104746E-002
  (zap_snow_temperature)zqsn:  -72036323.8330036
  
 Finished writing ./history/iceh_inst.1994-10-15-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.03235420974819
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.891805558912646E-003
  (zap_snow_temperature)zqsn:  -108807554.471309
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.36513356569318
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.180769332058264E-002
  (zap_snow_temperature)zqsn:  -108576279.474515
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.22807456953407
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.661857759989440E-003
  (zap_snow_temperature)zqsn:  -107976552.735665
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   43.3873990204684
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.968388288229406E-002
  (zap_snow_temperature)zqsn:  -80066625.4287549
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   70.2069870030719
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.654926141830403E-002
  (zap_snow_temperature)zqsn:  -61427548.1726051
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.79168861629509
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.225217865072101E-003
  (zap_snow_temperature)zqsn:  -108974812.245447
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.44365069465138
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.078302167250720E-003
  (zap_snow_temperature)zqsn:  -108521711.640231
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.49405010497660
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.644619095177358E-003
  (zap_snow_temperature)zqsn:  -107791705.058043
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   45.6533194588887
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.171616975506232E-002
  (zap_snow_temperature)zqsn:  -78491856.0424615
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   72.8518752452164
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.751110843981782E-002
  (zap_snow_temperature)zqsn:  -59589403.7420795
  
 Finished writing ./history/iceh_inst.1994-10-15-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.87241822866998
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.565366032035018E-004
  (zap_snow_temperature)zqsn:  -108918706.779439
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.30742863114574
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.140800100603415E-003
  (zap_snow_temperature)zqsn:  -107921403.249926
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.96507363001499
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.650548303637219E-003
  (zap_snow_temperature)zqsn:  -106769373.128612
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   57.6308446289786
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.739959320096720E-002
  (zap_snow_temperature)zqsn:  -70167715.5997524
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   86.2273758886917
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.369758240631714E-002
  (zap_snow_temperature)zqsn:  -50293698.3048771
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.48570022715914
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.049418693330670E-003
  (zap_snow_temperature)zqsn:  -108492488.056129
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.91741324983957
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.506825790277419E-002
  (zap_snow_temperature)zqsn:  -105412536.139626
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.5854884991437
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.070398892260027E-002
  (zap_snow_temperature)zqsn:  -102863297.202865
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   87.6370184699074
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.454346800900912E-002
  (zap_snow_temperature)zqsn:  -49314024.9037838
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   113.928598212607
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.149188727723819E-002
  (zap_snow_temperature)zqsn:  -31041902.8142022
  
 Finished writing ./history/iceh_inst.1994-10-15-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.18962205581266
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.333167988085794E-004
  (zap_snow_temperature)zqsn:  -108698256.463651
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.86964937453906
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.509391483085307E-002
  (zap_snow_temperature)zqsn:  -104750751.077683
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.3122913518818
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.062515062549063E-002
  (zap_snow_temperature)zqsn:  -101663203.756269
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   92.9385983354132
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.229627782540796E-002
  (zap_snow_temperature)zqsn:  -45629532.9288545
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   117.616310324433
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.753895849510581E-002
  (zap_snow_temperature)zqsn:  -28479016.6507256
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.16707296339958
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.109467604961250E-003
  (zap_snow_temperature)zqsn:  -108018947.631897
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   132.422495335985
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.127377604804004E-003
  (zap_snow_temperature)zqsn:  -18189014.1913974
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.567375730311
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.474100512175519E-003
  (zap_snow_temperature)zqsn:  -9748565.21494811
  
 Finished writing ./history/iceh_inst.1994-10-15-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.03531449779476
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.052850276613180E-003
  (zap_snow_temperature)zqsn:  -108110517.130323
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.7260253324283
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.961837182657713E-002
  (zap_snow_temperature)zqsn:  -102070646.914469
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   16.8576695102910
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.256844001559900E-002
  (zap_snow_temperature)zqsn:  -98504256.8437380
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   131.990440689667
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.194614195637287E-003
  (zap_snow_temperature)zqsn:  -18489283.5294949
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   143.975369107370
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.704857939374180E-003
  (zap_snow_temperature)zqsn:  -10159997.9777601
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.25643749105530
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.145615862218909E-003
  (zap_snow_temperature)zqsn:  -107956841.072466
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   139.012832220291
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.815810778286008E-003
  (zap_snow_temperature)zqsn:  -13608861.8635421
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.017819190081
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.001169983232465E-003
  (zap_snow_temperature)zqsn:  -7350576.01927739
  
 Finished writing ./history/iceh_inst.1994-10-15-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.07923200511271
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.157203359176554E-003
  (zap_snow_temperature)zqsn:  -108079995.341087
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.7224669053638
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.613044740800754E-002
  (zap_snow_temperature)zqsn:  -99988179.9501102
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   20.2663219734193
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.618223494933385E-002
  (zap_snow_temperature)zqsn:  -96135311.5549131
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   137.390766970389
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.544926299845992E-003
  (zap_snow_temperature)zqsn:  -14736164.7709193
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.798910474566
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.951124010533026E-003
  (zap_snow_temperature)zqsn:  -8197693.19838580
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.32728873016236
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.699846377494917E-004
  (zap_snow_temperature)zqsn:  -108602580.878312
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   127.260133884561
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.202470575577315E-003
  (zap_snow_temperature)zqsn:  -21776752.1529080
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   139.955302995798
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.688849304582895E-003
  (zap_snow_temperature)zqsn:  -12953863.5239803
  
 Finished writing ./history/iceh_inst.1994-10-15-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.68461228050837
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.536666469618286E-004
  (zap_snow_temperature)zqsn:  -109049228.157292
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.17280060368522
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.200643202693276E-002
  (zap_snow_temperature)zqsn:  -103845087.036451
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.0478092210297
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.457926836395626E-002
  (zap_snow_temperature)zqsn:  -101152033.547569
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   121.787338927056
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.114763438746118E-002
  (zap_snow_temperature)zqsn:  -25580235.1924743
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   135.928212566927
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.383362269997690E-002
  (zap_snow_temperature)zqsn:  -15752610.8302371
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   117.774075841476
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.608020252015577E-002
  (zap_snow_temperature)zqsn:  -28369372.7716910
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   132.884165854732
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.063004522130155E-002
  (zap_snow_temperature)zqsn:  -17868162.4142784
  
 Finished writing ./history/iceh_inst.1994-10-15-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.324830154868211
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.537452561635014E-004
  (zap_snow_temperature)zqsn:  -109994249.538970
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.30793283860122
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.900681319005707E-002
  (zap_snow_temperature)zqsn:  -106531092.835829
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.71070134125887
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.008445423454291E-002
  (zap_snow_temperature)zqsn:  -104861216.781852
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   101.000276642101
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.195878258056131E-002
  (zap_snow_temperature)zqsn:  -40026827.7392730
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   119.869818982117
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.603001068228673E-002
  (zap_snow_temperature)zqsn:  -26912873.2038082
  
 Finished writing ./history/iceh_inst.1994-10-15-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.3780358551241
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.343829354712671E-002
  (zap_snow_temperature)zqsn:  -89107872.6414058
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.6926266003427
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  0.207276398024111
  (zap_snow_temperature)zqsn:  -81939438.3652938
  
 Finished writing ./history/iceh_inst.1994-10-15-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.617178470032
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.060340489220032E-003
  (zap_snow_temperature)zqsn:  -1374193.30689689
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   85.8835135404045
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.482712488810645E-002
  (zap_snow_temperature)zqsn:  -50532675.7596897
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.494688767998
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.592893644035675E-004
  (zap_snow_temperature)zqsn:  -69361.2000167163
  
 Finished writing ./history/iceh_inst.1994-10-15-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.207468224097
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.751346171704502E-004
  (zap_snow_temperature)zqsn:  -268973.733617070
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   158.539625032661
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.058883878922292E-005
  (zap_snow_temperature)zqsn:  -38131.3948010822
  
istep1:     31344    idate:  19941016    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.5338474023008
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.296309967347505E-002
  (zap_snow_temperature)zqsn:  -101509226.732349
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.808720365253
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.466021286185486E-003
  (zap_snow_temperature)zqsn:  -1936055.52055630
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.699393449227
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.602120205719294E-004
  (zap_snow_temperature)zqsn:  -622075.540656056
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.09864714869127423E+06   1.56467173661338277E+07
total ice extent(km^2) =    7.57648303244764358E+06   1.83844563614550009E+07
total ice volume (m^3) =    8.26469287974376367E+12   1.77042380315343594E+13
total snw volume (m^3) =    7.17013778308569458E+11   4.50032221554110254E+12
tot kinetic energy (J) =    7.83694314085219062E+13   1.50099708489985437E+14
rms ice speed    (m/s) =        0.14161669847721373       0.13015905280966930
average albedo         =        0.92208460476586063       0.91739696354148093
max ice volume     (m) =       10.78365346150400939       7.55089698806431819
max ice speed    (m/s) =        0.81355681150434644       0.70818371753748255
max strength    (kN/m) =      288.91692699809647138     170.44212272607759928
  
 Finished writing ./history/iceh_inst.1994-10-16-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.33995716241099
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.059291684789868E-002
  (zap_snow_temperature)zqsn:  -103728916.571268
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.023922088183
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.862375664864668E-004
  (zap_snow_temperature)zqsn:  -1786494.62715428
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.763794891235
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.225503400394105E-004
  (zap_snow_temperature)zqsn:  -577317.826489600
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.632558416491
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.909504790068591E-004
  (zap_snow_temperature)zqsn:  -2058484.55170705
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.627867904996
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.716824419696379E-004
  (zap_snow_temperature)zqsn:  -671784.363385749
  
 Finished writing ./history/iceh_inst.1994-10-16-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.920587253809
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.299870704109239E-004
  (zap_snow_temperature)zqsn:  -1858310.27034804
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.718373665804
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.767719214773866E-004
  (zap_snow_temperature)zqsn:  -608884.669739654
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.1561796326653
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.648130240359205E-002
  (zap_snow_temperature)zqsn:  -93431938.2788903
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.059279965042
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.344122355290873E-004
  (zap_snow_temperature)zqsn:  -1761921.60989524
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.755370513383
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.226960690611627E-004
  (zap_snow_temperature)zqsn:  -583172.600609100
  
 Finished writing ./history/iceh_inst.1994-10-16-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.9964492756518
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.579600358977760E-002
  (zap_snow_temperature)zqsn:  -100492747.682408
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.271549110419
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.822185828972067E-004
  (zap_snow_temperature)zqsn:  -1614398.79924092
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.819002585696
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.934407464065305E-004
  (zap_snow_temperature)zqsn:  -538949.582993292
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.336379834346
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.632281901751864E-004
  (zap_snow_temperature)zqsn:  -1569342.74272606
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.837083526311
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.831428608496469E-004
  (zap_snow_temperature)zqsn:  -526383.690884207
  
 Finished writing ./history/iceh_inst.1994-10-16-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.0725911320120
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.842167527386922E-002
  (zap_snow_temperature)zqsn:  -92100070.6150743
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.463221068134
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.697848048728890E-004
  (zap_snow_temperature)zqsn:  -1481190.62206820
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.877890475347
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.876916879844366E-004
  (zap_snow_temperature)zqsn:  -498023.677443085
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.434102885570
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.192886831487209E-004
  (zap_snow_temperature)zqsn:  -1501427.17658675
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.861663291177
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.208593904712045E-004
  (zap_snow_temperature)zqsn:  -509301.245897856
  
 Finished writing ./history/iceh_inst.1994-10-16-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.3957935719266
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.680060166000925E-002
  (zap_snow_temperature)zqsn:  -100910191.383382
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.008190482180
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.623762552309164E-004
  (zap_snow_temperature)zqsn:  -1797427.77869446
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.707737354903
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.143497714579448E-004
  (zap_snow_temperature)zqsn:  -616276.693089406
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   28.1485698355821
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.974082276749167E-002
  (zap_snow_temperature)zqsn:  -90657306.9356672
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.532388811396
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.592713684496660E-004
  (zap_snow_temperature)zqsn:  -2128100.42385610
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.532269021119
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.448360353256000E-004
  (zap_snow_temperature)zqsn:  -738223.675702480
  
 Finished writing ./history/iceh_inst.1994-10-16-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.706008915721
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.088647992198163E-003
  (zap_snow_temperature)zqsn:  -2702417.92375212
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.230140033184
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.004370543503747E-004
  (zap_snow_temperature)zqsn:  -948197.279737464
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   153.313519814779
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.467889364778731E-003
  (zap_snow_temperature)zqsn:  -3670169.99912457
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.483649706543
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.080378869082205E-003
  (zap_snow_temperature)zqsn:  -1466993.12694656
  
 Finished writing ./history/iceh_inst.1994-10-16-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.2986073271569
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.479620180406894E-002
  (zap_snow_temperature)zqsn:  -102367693.879773
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.9625710731281
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.767367277247212E-002
  (zap_snow_temperature)zqsn:  -92871512.3555974
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.925383421356
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.528274474669030E-003
  (zap_snow_temperature)zqsn:  -3939917.02982604
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.339309807847
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.121224403555698E-003
  (zap_snow_temperature)zqsn:  -1567306.46974263
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   143.342842963730
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.754688439920280E-003
  (zap_snow_temperature)zqsn:  -10599590.9970671
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.211944057422
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.339807063470516E-003
  (zap_snow_temperature)zqsn:  -6520683.11897315
  
 Finished writing ./history/iceh_inst.1994-10-16-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.398908493604
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.091960387855115E-003
  (zap_snow_temperature)zqsn:  -9865646.57511495
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.951754170266
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.528663406353232E-003
  (zap_snow_temperature)zqsn:  -6006529.88674832
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.8376498837055
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.595028380900973E-002
  (zap_snow_temperature)zqsn:  -91568370.0838223
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   145.499481473052
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.900131551560529E-003
  (zap_snow_temperature)zqsn:  -9100770.36585843
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.886229871147
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.195524389552663E-003
  (zap_snow_temperature)zqsn:  -5357087.96415048
  
 Finished writing ./history/iceh_inst.1994-10-16-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.1400763470126
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.336971195072979E-002
  (zap_snow_temperature)zqsn:  -101087909.740353
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.837741089090
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.081737061151659E-003
  (zap_snow_temperature)zqsn:  -9560666.69790442
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.509628213534
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.397008916482477E-003
  (zap_snow_temperature)zqsn:  -5618818.58415792
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   143.838387828176
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.389385217790979E-003
  (zap_snow_temperature)zqsn:  -10255197.2271743
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.884740026117
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.762497621321263E-003
  (zap_snow_temperature)zqsn:  -6053103.37664919
  
 Finished writing ./history/iceh_inst.1994-10-16-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.3280787742217
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.658561235773020E-002
  (zap_snow_temperature)zqsn:  -93312471.8134914
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   142.371682838364
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.927557355369367E-003
  (zap_snow_temperature)zqsn:  -11274527.8609936
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.050055652879
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.365194272873281E-003
  (zap_snow_temperature)zqsn:  -6633192.32236228
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.6943109059845
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.804654486096403E-002
  (zap_snow_temperature)zqsn:  -100702727.806559
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.882295993897
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.572696381573206E-003
  (zap_snow_temperature)zqsn:  -9529701.93016134
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.339930285595
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.561662680979258E-003
  (zap_snow_temperature)zqsn:  -5041775.25011740
  
 Finished writing ./history/iceh_inst.1994-10-16-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   143.871542479314
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.024129534522314E-003
  (zap_snow_temperature)zqsn:  -10232155.4077266
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.798279087163
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.028547855997768E-003
  (zap_snow_temperature)zqsn:  -5418212.00000333
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   21.2101886185079
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.784189403096102E-002
  (zap_snow_temperature)zqsn:  -95479343.1139094
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.218939793557
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.674311862624847E-003
  (zap_snow_temperature)zqsn:  -8600761.22227386
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.750285612872
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.269584233084244E-003
  (zap_snow_temperature)zqsn:  -4061606.50476650
  
 Finished writing ./history/iceh_inst.1994-10-16-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.369467366405
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.164872689157802E-003
  (zap_snow_temperature)zqsn:  -8496147.56969607
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.605399719959
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.837603844905447E-003
  (zap_snow_temperature)zqsn:  -4162299.30262318
  
istep1:     31368    idate:  19941016    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.713704007672
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.765770242523097E-003
  (zap_snow_temperature)zqsn:  -7561929.98874830
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.920077300015
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.668522294741369E-003
  (zap_snow_temperature)zqsn:  -3943604.67803575
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.13211357028496638E+06   1.56273306019919422E+07
total ice extent(km^2) =    7.60617322123399749E+06   1.83719612109107599E+07
total ice volume (m^3) =    8.28159862953544727E+12   1.77012270941642266E+13
total snw volume (m^3) =    7.22365654740721924E+11   4.50405686997923633E+12
tot kinetic energy (J) =    5.80349524945148906E+13   1.37244397120846781E+14
rms ice speed    (m/s) =        0.12173253250027992       0.12446593326295496
average albedo         =        0.98366658291619313       0.89554995218355715
max ice volume     (m) =       10.79063032277267808       7.57132452983387427
max ice speed    (m/s) =        0.93454554802248768       0.69702582502798704
max strength    (kN/m) =      288.89665331927898251     177.51416578242759670
  
 Finished writing ./history/iceh_inst.1994-10-16-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.7538795992037
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.557114591493454E-002
  (zap_snow_temperature)zqsn:  -102051288.756145
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.933886269277
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.023952697012070E-003
  (zap_snow_temperature)zqsn:  -6713927.72057793
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   153.542218283726
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.942287386643062E-003
  (zap_snow_temperature)zqsn:  -3511229.13717603
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.8986716505825
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.821405390152260E-002
  (zap_snow_temperature)zqsn:  -92915921.1762782
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.134828789872
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.358235637480033E-003
  (zap_snow_temperature)zqsn:  -8659216.68761488
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.126575009372
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.756969690684124E-003
  (zap_snow_temperature)zqsn:  -5190052.89998675
  
 Finished writing ./history/iceh_inst.1994-10-16-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.407002256473
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.652319776480977E-003
  (zap_snow_temperature)zqsn:  -7775081.57179661
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.935772591773
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.937007690315298E-003
  (zap_snow_temperature)zqsn:  -4627676.76416927
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.474543146998
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.545322024544031E-003
  (zap_snow_temperature)zqsn:  -8423122.00369903
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.034502904340
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.954991814328437E-003
  (zap_snow_temperature)zqsn:  -5254041.17154198
  
 Finished writing ./history/iceh_inst.1994-10-16-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   32.1595530504733
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.679715395683393E-002
  (zap_snow_temperature)zqsn:  -87869753.8209821
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   146.731080205593
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.433095736971804E-003
  (zap_snow_temperature)zqsn:  -8244833.87871722
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.139090984672
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.842971051552969E-003
  (zap_snow_temperature)zqsn:  -5181354.54747252
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   20.5725165857505
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.409851891589255E-002
  (zap_snow_temperature)zqsn:  -95922512.4232351
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.489446340746
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.449665948603909E-003
  (zap_snow_temperature)zqsn:  -4937864.58210808
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.743138999944
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.448966920956078E-003
  (zap_snow_temperature)zqsn:  -2676613.25781859
  
 Finished writing ./history/iceh_inst.1994-10-16-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.835070839295
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.340962785640896E-003
  (zap_snow_temperature)zqsn:  -4697662.46810711
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.879856546922
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.357016011575246E-003
  (zap_snow_temperature)zqsn:  -2581597.29701986
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   37.8432685551384
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.707324664890283E-002
  (zap_snow_temperature)zqsn:  -83919685.2195499
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.191339766599
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.614887229807349E-004
  (zap_snow_temperature)zqsn:  -3060102.68900935
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.572660097463
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.251764198231058E-004
  (zap_snow_temperature)zqsn:  -1405132.68546487
  
 Finished writing ./history/iceh_inst.1994-10-16-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.543592467220
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.730246734143829E-004
  (zap_snow_temperature)zqsn:  -2815294.10713110
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.698172502836
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.624408282191300E-004
  (zap_snow_temperature)zqsn:  -1317904.07397907
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.868520336694
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.933337275938108E-004
  (zap_snow_temperature)zqsn:  -2589475.73640470
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.830381360090
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.001822992105923E-004
  (zap_snow_temperature)zqsn:  -1226021.56236469
  
 Finished writing ./history/iceh_inst.1994-10-16-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   25.5908522631270
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.232473628924301E-002
  (zap_snow_temperature)zqsn:  -92434869.4941720
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   38.8646145007099
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.609568188445458E-002
  (zap_snow_temperature)zqsn:  -83209870.2142966
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.042874151527
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.486792352894829E-004
  (zap_snow_temperature)zqsn:  -2468303.32217176
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.886336364735
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.699877497738054E-004
  (zap_snow_temperature)zqsn:  -1187133.95323651
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.123600608183
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.181525062926985E-004
  (zap_snow_temperature)zqsn:  -2412200.04932492
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.869043652910
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.610913814250920E-004
  (zap_snow_temperature)zqsn:  -1199152.04210033
  
 Finished writing ./history/iceh_inst.1994-10-16-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.261970851562
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.826737712303859E-004
  (zap_snow_temperature)zqsn:  -2316035.49758165
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.910038491179
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.374367358878336E-004
  (zap_snow_temperature)zqsn:  -1170661.44940070
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.5104048728514
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.550595859558985E-002
  (zap_snow_temperature)zqsn:  -82066078.8214657
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.749767434353
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.902122140737453E-004
  (zap_snow_temperature)zqsn:  -1977026.62847301
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.225500923009
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.300135924974098E-004
  (zap_snow_temperature)zqsn:  -951421.368527365
  
 Finished writing ./history/iceh_inst.1994-10-16-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.8785317524462
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.288608617669189E-002
  (zap_snow_temperature)zqsn:  -88760038.0026849
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.832303996783
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.738780997023244E-004
  (zap_snow_temperature)zqsn:  -1919665.36831558
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.236133577005
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.245956237364610E-004
  (zap_snow_temperature)zqsn:  -944031.886653141
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.363804893138
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.480070832514021E-004
  (zap_snow_temperature)zqsn:  -2245262.87536674
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.810154651702
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.516527892070087E-004
  (zap_snow_temperature)zqsn:  -1240078.72015989
  
 Finished writing ./history/iceh_inst.1994-10-16-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   41.9980935047355
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.655920677142093E-002
  (zap_snow_temperature)zqsn:  -81032164.9760789
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   155.303073681848
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.910271341765395E-004
  (zap_snow_temperature)zqsn:  -2287469.85258944
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.718420792198
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.138962616589267E-004
  (zap_snow_temperature)zqsn:  -1303831.91783797
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.463953967861
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.156682269931325E-003
  (zap_snow_temperature)zqsn:  -4260601.27141598
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.406322433591
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.445231798797370E-003
  (zap_snow_temperature)zqsn:  -2910694.03510302
  
 Finished writing ./history/iceh_inst.1994-10-16-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.024723034510
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.305560192711003E-003
  (zap_snow_temperature)zqsn:  -4565857.98547592
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.086786875208
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.639666456233451E-003
  (zap_snow_temperature)zqsn:  -3132764.85746805
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.107871944234
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.592165316380790E-003
  (zap_snow_temperature)zqsn:  -5203051.15619650
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   153.401824838426
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.024601692987915E-003
  (zap_snow_temperature)zqsn:  -3608799.77379053
  
 Finished writing ./history/iceh_inst.1994-10-16-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   36.2543611218352
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.716093828775382E-002
  (zap_snow_temperature)zqsn:  -85023944.1075470
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.363905786087
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.449222205221130E-003
  (zap_snow_temperature)zqsn:  -5025112.75678529
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   153.599783387673
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.834613593818122E-003
  (zap_snow_temperature)zqsn:  -3471222.54123489
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   21.8961826129628
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.991448779517107E-002
  (zap_snow_temperature)zqsn:  -95002591.0076431
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.417191540553
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.556617134003484E-003
  (zap_snow_temperature)zqsn:  -5683060.22314633
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.842470822892
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.009232909756924E-003
  (zap_snow_temperature)zqsn:  -3997539.62750630
  
 Finished writing ./history/iceh_inst.1994-10-16-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.604158192504
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.441112531891655E-003
  (zap_snow_temperature)zqsn:  -5553122.13937363
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   153.005783618352
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.849291190774207E-003
  (zap_snow_temperature)zqsn:  -3884040.50091746
  
istep1:     31392    idate:  19941017    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   33.8330997841614
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.389750538578827E-002
  (zap_snow_temperature)zqsn:  -86706672.3120035
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.544342120755
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.836309094393956E-003
  (zap_snow_temperature)zqsn:  -7679633.11291798
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.501732187532
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.477326393829874E-003
  (zap_snow_temperature)zqsn:  -5624306.16430878
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.17354998549255636E+06   1.56074517451672275E+07
total ice extent(km^2) =    7.64542342930215690E+06   1.83563542527689077E+07
total ice volume (m^3) =    8.29929892735214258E+12   1.77027767020486641E+13
total snw volume (m^3) =    7.26474654551463623E+11   4.49723142976652441E+12
tot kinetic energy (J) =    4.26333105787499219E+13   1.13794142588099797E+14
rms ice speed    (m/s) =        0.10421958486374462       0.11333742240580889
average albedo         =        0.92259444535350721       0.90996072805594364
max ice volume     (m) =       10.79049207169273572       7.54280507957094049
max ice speed    (m/s) =        0.86684552716679686       0.65685433541559635
max strength    (kN/m) =      287.01162832889480114     181.37412637872236587
  
 Finished writing ./history/iceh_inst.1994-10-17-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   29.5325252470312
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.173043564030338E-002
  (zap_snow_temperature)zqsn:  -89695485.6038182
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.627089176054
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.755585873413857E-003
  (zap_snow_temperature)zqsn:  -7622125.56442568
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.596570711060
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.358472165068433E-003
  (zap_snow_temperature)zqsn:  -5558395.28722769
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.183786252256
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.150917346240135E-003
  (zap_snow_temperature)zqsn:  -10015152.2304072
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.736169466395
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.998903392447727E-003
  (zap_snow_temperature)zqsn:  -7546316.94424448
  
 Finished writing ./history/iceh_inst.1994-10-17-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   35.4392596744018
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.245155938270603E-002
  (zap_snow_temperature)zqsn:  -85590423.3114842
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.537769928689
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.982686640178184E-003
  (zap_snow_temperature)zqsn:  -9769140.65495989
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.069938995811
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.746284788755406E-003
  (zap_snow_temperature)zqsn:  -7314353.79669104
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   34.3721449028732
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.073348403163653E-002
  (zap_snow_temperature)zqsn:  -86332046.7354012
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.685791467878
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.360414322181277E-003
  (zap_snow_temperature)zqsn:  -6886348.64565396
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.576737034445
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.773773166276434E-003
  (zap_snow_temperature)zqsn:  -4877199.29580146
  
 Finished writing ./history/iceh_inst.1994-10-17-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.349253736112
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.144652297016545E-003
  (zap_snow_temperature)zqsn:  -6425255.63847665
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.098271470681
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.479181405207848E-003
  (zap_snow_temperature)zqsn:  -4514743.29330607
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   44.0707449021350
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.113154742001944E-002
  (zap_snow_temperature)zqsn:  -79591713.7079142
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.316292716600
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.253177934545098E-003
  (zap_snow_temperature)zqsn:  -7838122.88781749
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.405554188299
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.677613838644714E-003
  (zap_snow_temperature)zqsn:  -5691147.95021619
  
 Finished writing ./history/iceh_inst.1994-10-17-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.8525070510119
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.765193061485519E-002
  (zap_snow_temperature)zqsn:  -81828324.6496877
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.912698336715
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.102869670727201E-003
  (zap_snow_temperature)zqsn:  -7423632.90994979
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   150.816256668222
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.478731614200127E-003
  (zap_snow_temperature)zqsn:  -5405717.94071921
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   46.5628159522455
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.890724272864386E-003
  (zap_snow_temperature)zqsn:  -77859774.1695084
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   125.132316883665
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.716932153186161E-003
  (zap_snow_temperature)zqsn:  -23255542.4121905
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   131.188827814226
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.212974430419529E-003
  (zap_snow_temperature)zqsn:  -19046388.4456695
  
 Finished writing ./history/iceh_inst.1994-10-17-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   29.8213647931497
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.215601231253781E-002
  (zap_snow_temperature)zqsn:  -89494747.8960568
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.8515765544353
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.080146620854421E-002
  (zap_snow_temperature)zqsn:  -63759491.3261986
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   126.433435524025
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.451515045543636E-003
  (zap_snow_temperature)zqsn:  -22351290.9795129
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   132.221641370835
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.796702788597540E-003
  (zap_snow_temperature)zqsn:  -18328603.6800973
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.161511570124017
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.347609960136900E-005
  (zap_snow_temperature)zqsn:  -110107752.688995
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   21.1054975110453
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.618270285498478E-003
  (zap_snow_temperature)zqsn:  -95552101.3397738
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   29.8371563738736
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.349664292506107E-003
  (zap_snow_temperature)zqsn:  -89483773.0632853
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   85.7565173860217
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.536142128933282E-003
  (zap_snow_temperature)zqsn:  -50620935.5470627
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   94.3621039341299
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.196941412753854E-003
  (zap_snow_temperature)zqsn:  -44640225.0078584
  
 Finished writing ./history/iceh_inst.1994-10-17-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.184467258447295
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.375758564011149E-005
  (zap_snow_temperature)zqsn:  -110091798.944724
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   21.3348365209525
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.486641600684601E-003
  (zap_snow_temperature)zqsn:  -95392715.3146684
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.1658408174428
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.247727189712804E-003
  (zap_snow_temperature)zqsn:  -89255343.9486936
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   85.5439132282558
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.451631066265395E-003
  (zap_snow_temperature)zqsn:  -50768691.1846268
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   94.1016761365930
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.053869225833974E-003
  (zap_snow_temperature)zqsn:  -44821217.1185906
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.133930184201005
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.378828409771015E-006
  (zap_snow_temperature)zqsn:  -110126921.200584
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.1138951623379
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.159922346677367E-003
  (zap_snow_temperature)zqsn:  -99716145.1400784
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   21.7741671811890
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.709367818007148E-003
  (zap_snow_temperature)zqsn:  -95087389.2924173
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.2378140983761
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.350082638800895E-003
  (zap_snow_temperature)zqsn:  -62101103.9579106
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   77.7341202580555
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.146732964178554E-003
  (zap_snow_temperature)zqsn:  -56196341.1030566
  
 Finished writing ./history/iceh_inst.1994-10-17-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.140263432081839
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.552874637572201E-006
  (zap_snow_temperature)zqsn:  -110122519.719972
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.2168770762977
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.069776894004530E-003
  (zap_snow_temperature)zqsn:  -99644574.7695146
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.1117184835900
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.630978019216837E-003
  (zap_snow_temperature)zqsn:  -94852797.8882746
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.2660201297964
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.251648261967531E-003
  (zap_snow_temperature)zqsn:  -62081501.3301941
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   77.7331227579033
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.965363684290856E-003
  (zap_snow_temperature)zqsn:  -56197034.3457124
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.159793528799717
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.156346379070778E-005
  (zap_snow_temperature)zqsn:  -110108946.693355
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   16.3738782276647
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.986915340094527E-003
  (zap_snow_temperature)zqsn:  -98840482.1093376
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   25.8738206470360
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.134419284888926E-003
  (zap_snow_temperature)zqsn:  -92238212.1267229
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   75.9945284272990
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.213254356669895E-003
  (zap_snow_temperature)zqsn:  -57405322.6335958
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   84.5510362268324
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.787209377761613E-003
  (zap_snow_temperature)zqsn:  -51458720.8430760
  
 Finished writing ./history/iceh_inst.1994-10-17-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.147422249896856
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.171062069560969E-005
  (zap_snow_temperature)zqsn:  -110117544.484767
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.6056984527571
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.022360898601707E-003
  (zap_snow_temperature)zqsn:  -100069331.689303
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   25.5706546727459
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.069775347958059E-003
  (zap_snow_temperature)zqsn:  -92448906.4155351
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.9300156755072
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.196778199079816E-003
  (zap_snow_temperature)zqsn:  -58145137.7058360
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   83.5516306248937
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.773387768549385E-003
  (zap_snow_temperature)zqsn:  -52153287.7483114
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.170902592993999
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.746063585827485E-005
  (zap_snow_temperature)zqsn:  -110101226.115921
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.2214559891801
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.472220402499208E-003
  (zap_snow_temperature)zqsn:  -96861472.5166396
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   34.6137657568173
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.380162400220970E-003
  (zap_snow_temperature)zqsn:  -86164125.0743271
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   89.6686845399636
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.141165743232021E-003
  (zap_snow_temperature)zqsn:  -47902057.6184161
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   98.4114174160247
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.435063106342508E-003
  (zap_snow_temperature)zqsn:  -41826033.1242112
  
 Finished writing ./history/iceh_inst.1994-10-17-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.164498348893862
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.767813981279272E-005
  (zap_snow_temperature)zqsn:  -110105676.937486
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   18.2552169184367
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.403582488297950E-003
  (zap_snow_temperature)zqsn:  -97532989.3460249
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   34.6969550668626
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.261447511250041E-003
  (zap_snow_temperature)zqsn:  -86106310.1676319
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   89.3767441656218
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.078914639527090E-003
  (zap_snow_temperature)zqsn:  -48104950.3397762
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   98.2477206328728
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.327561493389573E-003
  (zap_snow_temperature)zqsn:  -41939799.1145661
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.151011317025382
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.628909841742376E-005
  (zap_snow_temperature)zqsn:  -110115050.154894
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.9911215581782
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.669936635576848E-003
  (zap_snow_temperature)zqsn:  -99106490.3394973
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   32.3261336028192
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.833832413599642E-003
  (zap_snow_temperature)zqsn:  -87753983.6687127
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   85.1792281192222
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.053600969398203E-003
  (zap_snow_temperature)zqsn:  -51022140.0417030
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   94.2166342425114
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.347392515342320E-003
  (zap_snow_temperature)zqsn:  -44741323.5341394
  
 Finished writing ./history/iceh_inst.1994-10-17-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.124392690103199
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.633985537475915E-005
  (zap_snow_temperature)zqsn:  -110133549.568232
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.0073821667303
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.712698737134175E-003
  (zap_snow_temperature)zqsn:  -100485149.541766
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.2654933720821
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.935796557682511E-003
  (zap_snow_temperature)zqsn:  -89186087.4162704
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   81.6437059655986
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.261540897394199E-003
  (zap_snow_temperature)zqsn:  -53479257.2280283
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   90.9337882720266
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.766518238650760E-003
  (zap_snow_temperature)zqsn:  -47022835.8267070
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  6.859065761066313E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.235867176051687E-006
  (zap_snow_temperature)zqsn:  -110172330.864774
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.82249563950196
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.738777151197152E-003
  (zap_snow_temperature)zqsn:  -105478501.980459
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.4682289084968
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.686096694226296E-003
  (zap_snow_temperature)zqsn:  -100164870.273173
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   50.9554399366824
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.032527117221955E-003
  (zap_snow_temperature)zqsn:  -74806988.3528045
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.9019160252276
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.861228636674379E-003
  (zap_snow_temperature)zqsn:  -69284346.4007873
  
 Finished writing ./history/iceh_inst.1994-10-17-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  5.814085322018078E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.260714006120449E-006
  (zap_snow_temperature)zqsn:  -110179593.269829
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.68395796889653
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.676696425750264E-003
  (zap_snow_temperature)zqsn:  -105574782.890776
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.0983338364202
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.719257096154502E-003
  (zap_snow_temperature)zqsn:  -101116919.950365
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   50.0323579889316
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.020479340571776E-003
  (zap_snow_temperature)zqsn:  -75448511.8448523
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.0257729866308
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.858189034864743E-003
  (zap_snow_temperature)zqsn:  -69893248.2897513
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  3.103782037987351E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.902717840921912E-006
  (zap_snow_temperature)zqsn:  -110198429.335592
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.37355321769648
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.830086798045752E-003
  (zap_snow_temperature)zqsn:  -107180467.984765
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.28660477736516
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.391419182431550E-003
  (zap_snow_temperature)zqsn:  -105850935.411827
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   32.9774309157224
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.321135397239599E-003
  (zap_snow_temperature)zqsn:  -87301345.0621913
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   39.1068264068180
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.726444628925457E-003
  (zap_snow_temperature)zqsn:  -83041537.7837896
  
 Finished writing ./history/iceh_inst.1994-10-17-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  1.941560150609141E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.916322905721931E-006
  (zap_snow_temperature)zqsn:  -110206506.545265
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.49716067050389
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.795067967966666E-003
  (zap_snow_temperature)zqsn:  -107094563.277213
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.46583533027082
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.367471947090192E-003
  (zap_snow_temperature)zqsn:  -105726373.762168
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   33.4484641019986
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.256805945558197E-003
  (zap_snow_temperature)zqsn:  -86973986.4183930
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   39.7337446536801
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.596385193055785E-003
  (zap_snow_temperature)zqsn:  -82605842.1405854
  
istep1:     31416    idate:  19941017    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  1.664591944966189E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.942742303200793E-006
  (zap_snow_temperature)zqsn:  -110208431.418901
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.65226273072773
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.767042695521056E-003
  (zap_snow_temperature)zqsn:  -106986770.447399
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.69157164908859
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.347772460947826E-003
  (zap_snow_temperature)zqsn:  -105569491.535316
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   33.9092840894371
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.197680083580216E-003
  (zap_snow_temperature)zqsn:  -86653725.7435230
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.3153839841626
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.474515675248963E-003
  (zap_snow_temperature)zqsn:  -82201614.4386867
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.23799828150625341E+06   1.55877812306284327E+07
total ice extent(km^2) =    7.68909959642205015E+06   1.83409343640560657E+07
total ice volume (m^3) =    8.31809652446433398E+12   1.77077778477826406E+13
total snw volume (m^3) =    7.29728944183871582E+11   4.49686549866875781E+12
tot kinetic energy (J) =    2.30788558789072812E+13   9.87193876547131719E+13
rms ice speed    (m/s) =        0.07659069687399619       0.10555040009111813
average albedo         =        0.98419227159687250       0.89080980028538492
max ice volume     (m) =       10.78757264774133695       7.50146078908898506
max ice speed    (m/s) =        0.93568157575497524       0.64336746596925665
max strength    (kN/m) =      284.26551047147614781     179.88591685604242798
  
 Finished writing ./history/iceh_inst.1994-10-17-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  2.477697052877128E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.016511172696448E-006
  (zap_snow_temperature)zqsn:  -110202780.501022
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.54062784497478
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.753721286376162E-003
  (zap_snow_temperature)zqsn:  -107064354.460299
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.53721647899764
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.340914836359578E-003
  (zap_snow_temperature)zqsn:  -105676765.291426
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   32.8407314695854
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.191913354819593E-003
  (zap_snow_temperature)zqsn:  -87396348.4432676
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   39.0806315096627
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.475406305903114E-003
  (zap_snow_temperature)zqsn:  -83059742.7134146
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  3.578449741252106E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.940534837733429E-006
  (zap_snow_temperature)zqsn:  -110195130.489988
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.32291522512987
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.645536879284209E-003
  (zap_snow_temperature)zqsn:  -107215660.376839
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.20170532434597
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.251769575514205E-003
  (zap_snow_temperature)zqsn:  -105909938.833686
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.8400548700376
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.136157034170852E-003
  (zap_snow_temperature)zqsn:  -88786778.6664213
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   36.7229605257178
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.381160980023211E-003
  (zap_snow_temperature)zqsn:  -84698276.8938367
  
 Finished writing ./history/iceh_inst.1994-10-17-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  3.917345899815697E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.000242083420484E-006
  (zap_snow_temperature)zqsn:  -110192775.229465
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.11248957977617
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.627059414324660E-003
  (zap_snow_temperature)zqsn:  -107361901.991847
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.89237416265171
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.236389346238413E-003
  (zap_snow_temperature)zqsn:  -106124917.804440
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   29.2438744862295
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.141694937323496E-003
  (zap_snow_temperature)zqsn:  -89896092.1095603
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   34.8365086326371
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.407610804164869E-003
  (zap_snow_temperature)zqsn:  -86009323.2304898
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  4.669783066931987E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.047518360681450E-006
  (zap_snow_temperature)zqsn:  -110187545.941641
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.31456373555322
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.320568776452850E-003
  (zap_snow_temperature)zqsn:  -105831504.495065
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.09732607591024
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.632770008448283E-003
  (zap_snow_temperature)zqsn:  -103897540.323764
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   42.4971789460689
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.916440369200688E-003
  (zap_snow_temperature)zqsn:  -80685310.5760610
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   49.8279394175794
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.785103599005857E-003
  (zap_snow_temperature)zqsn:  -75590578.6635707
  
 Finished writing ./history/iceh_inst.1994-10-17-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   136.707974574791
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.952179541108774E-003
  (zap_snow_temperature)zqsn:  -15210691.8300118
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.233979437993
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.875161061363217E-003
  (zap_snow_temperature)zqsn:  -7895328.97018347
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   137.752423104809
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.904557112792140E-003
  (zap_snow_temperature)zqsn:  -14484820.9906200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   144.872418358638
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.343443881675434E-003
  (zap_snow_temperature)zqsn:  -9536566.68911384
  
 Finished writing ./history/iceh_inst.1994-10-17-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.5470499789251
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.732083930149702E-002
  (zap_snow_temperature)zqsn:  -96635191.2056466
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   23.7186501361499
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.138552425082594E-002
  (zap_snow_temperature)zqsn:  -93736012.5283785
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   136.183972802363
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.107871114860653E-003
  (zap_snow_temperature)zqsn:  -15574862.5818138
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   142.076067927316
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.927627048136001E-003
  (zap_snow_temperature)zqsn:  -11479974.3118740
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   135.556052902227
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.289415395599727E-003
  (zap_snow_temperature)zqsn:  -16011254.3540104
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   139.827799780573
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.474644824468282E-003
  (zap_snow_temperature)zqsn:  -13042475.7084971
  
 Finished writing ./history/iceh_inst.1994-10-17-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   133.922796703336
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.564635800448008E-003
  (zap_snow_temperature)zqsn:  -17146334.7471153
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   137.886955866778
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.003161998310759E-003
  (zap_snow_temperature)zqsn:  -14391323.4117067
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   20.5396271075522
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.201583091901052E-002
  (zap_snow_temperature)zqsn:  -95945369.9527933
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   132.579052758817
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.841404275993916E-003
  (zap_snow_temperature)zqsn:  -18080209.9136773
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   136.369813956921
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.509883374234741E-003
  (zap_snow_temperature)zqsn:  -15445706.6962188
  
 Finished writing ./history/iceh_inst.1994-10-17-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.5111757357234
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.577447303121217E-002
  (zap_snow_temperature)zqsn:  -100830003.087187
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   131.702933337373
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.111738397124221E-003
  (zap_snow_temperature)zqsn:  -18689095.3891922
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   135.413835121202
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.981570759759540E-003
  (zap_snow_temperature)zqsn:  -16110092.8674672
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   131.089730629280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.397025978259153E-003
  (zap_snow_temperature)zqsn:  -19115259.0072628
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   134.760336604708
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.466019847373363E-003
  (zap_snow_temperature)zqsn:  -16564261.2664601
  
 Finished writing ./history/iceh_inst.1994-10-17-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   18.0205431877750
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.331750802520268E-002
  (zap_snow_temperature)zqsn:  -97696082.8953602
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   130.959744832689
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.716408737164795E-003
  (zap_snow_temperature)zqsn:  -19205596.5361778
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   134.570947404002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.996611051493742E-003
  (zap_snow_temperature)zqsn:  -16695882.9731665
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   134.328213136834
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.649206029053124E-003
  (zap_snow_temperature)zqsn:  -16864578.4341628
  
 Finished writing ./history/iceh_inst.1994-10-17-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.3100254859031
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.824117363838136E-002
  (zap_snow_temperature)zqsn:  -102359758.487807
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   64.1006130156028
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.290295706172545E-003
  (zap_snow_temperature)zqsn:  -65671355.9664164
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   135.252028154808
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.863816775164690E-003
  (zap_snow_temperature)zqsn:  -16222545.4729715
  
 Finished writing ./history/iceh_inst.1994-10-17-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.5781991323013
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.390346684076950E-002
  (zap_snow_temperature)zqsn:  -100088443.167033
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   67.8418959673833
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.961406253206290E-003
  (zap_snow_temperature)zqsn:  -63071239.1405880
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.5687857897444
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.446610853862349E-002
  (zap_snow_temperature)zqsn:  -61871085.2518435
  
 Finished writing ./history/iceh_inst.1994-10-17-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.2481297034181
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.137805102186375E-003
  (zap_snow_temperature)zqsn:  -62093934.8187185
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   70.8657561606170
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.477007229591437E-002
  (zap_snow_temperature)zqsn:  -60969716.7834944
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.3197220208795
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.868269091380376E-002
  (zap_snow_temperature)zqsn:  -103047999.589929
  
 Finished writing ./history/iceh_inst.1994-10-17-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.7693320933064
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.534201974698581E-002
  (zap_snow_temperature)zqsn:  -99260629.5817939
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   67.9721603255390
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.176425642294913E-003
  (zap_snow_temperature)zqsn:  -62980708.0169569
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   70.1212054602921
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.487401014680428E-002
  (zap_snow_temperature)zqsn:  -61487164.6292062
  
 Finished writing ./history/iceh_inst.1994-10-17-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   68.6878115240812
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.756963294013664E-003
  (zap_snow_temperature)zqsn:  -62483344.7469940
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   70.4657972402901
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.590538610491597E-002
  (zap_snow_temperature)zqsn:  -61247680.2339432
  
istep1:     31440    idate:  19941018    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.29546339250300080E+06   1.55786501207468193E+07
total ice extent(km^2) =    7.72409902776717953E+06   1.83269822011588961E+07
total ice volume (m^3) =    8.33969707803504102E+12   1.77138542185082773E+13
total snw volume (m^3) =    7.33084191024115723E+11   4.48781195679216895E+12
tot kinetic energy (J) =    1.87921073561216133E+13   1.01678901467839719E+14
rms ice speed    (m/s) =        0.06902083385523289       0.10711305752343067
average albedo         =        0.92469471862988428       0.90500393531373313
max ice volume     (m) =       10.78507654270054950       7.48192598664881370
max ice speed    (m/s) =        1.01576788053483469       0.77481936642543603
max strength    (kN/m) =      281.63616927606733498     177.83990056942374736
  
 Finished writing ./history/iceh_inst.1994-10-18-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.01217905641199
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.858117903487250E-002
  (zap_snow_temperature)zqsn:  -104651695.799375
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   17.0101561499009
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.548931477578464E-002
  (zap_snow_temperature)zqsn:  -98398281.6789419
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   65.2742523473313
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.028824901906055E-002
  (zap_snow_temperature)zqsn:  -64855700.1036517
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   67.6899243822972
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.876919079356218E-002
  (zap_snow_temperature)zqsn:  -63176856.3527911
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.83161215133401
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.059683474706053E-002
  (zap_snow_temperature)zqsn:  -107557106.187066
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.37556154406407
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.924879630670911E-003
  (zap_snow_temperature)zqsn:  -105094132.238106
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.2898872874806
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.783932255825482E-003
  (zap_snow_temperature)zqsn:  -89169134.1329467
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   37.5873125098074
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.645204298648805E-002
  (zap_snow_temperature)zqsn:  -84097569.5519340
  
 Finished writing ./history/iceh_inst.1994-10-18-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.92315944260677
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.077639919203606E-002
  (zap_snow_temperature)zqsn:  -107493482.650577
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.00121815598797
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.111197175492825E-003
  (zap_snow_temperature)zqsn:  -105354293.405951
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.2930525054681
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.899983517642629E-003
  (zap_snow_temperature)zqsn:  -89166934.3697498
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   37.8412413008541
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.677260351376586E-002
  (zap_snow_temperature)zqsn:  -83921094.1207324
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   99.8662432718035
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.118017016629928E-002
  (zap_snow_temperature)zqsn:  -40814958.2509620
  
 Finished writing ./history/iceh_inst.1994-10-18-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   50.1658152542735
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.026566994240802E-002
  (zap_snow_temperature)zqsn:  -75355761.7145850
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   103.430308714319
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.944755303434140E-002
  (zap_snow_temperature)zqsn:  -38338004.0497227
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   120.209791156051
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.424031930460873E-002
  (zap_snow_temperature)zqsn:  -26676599.3423675
  
 Finished writing ./history/iceh_inst.1994-10-18-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   70.1683308241511
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.042230158426053E-002
  (zap_snow_temperature)zqsn:  -61454413.4438315
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   121.830295152662
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.358829398724607E-002
  (zap_snow_temperature)zqsn:  -25550381.4748031
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.34648705397186
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.128492902658848E-002
  (zap_snow_temperature)zqsn:  -103724378.427231
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.9286353768155
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.609625617481617E-002
  (zap_snow_temperature)zqsn:  -99844896.9858207
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   117.179518627555
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.479572127782611E-002
  (zap_snow_temperature)zqsn:  -28782578.1442216
  
 Finished writing ./history/iceh_inst.1994-10-18-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   59.9151528893554
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.557114581420433E-003
  (zap_snow_temperature)zqsn:  -68580167.0449558
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   119.452174956233
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.365086129702798E-002
  (zap_snow_temperature)zqsn:  -27203127.4489171
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   125.905061433896
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.125771225130800E-002
  (zap_snow_temperature)zqsn:  -22718500.4046708
  
 Finished writing ./history/iceh_inst.1994-10-18-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   58.6760424890214
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.025862053369565E-002
  (zap_snow_temperature)zqsn:  -69441323.9909799
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   122.993765349406
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.383847178003629E-002
  (zap_snow_temperature)zqsn:  -24741792.9574699
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   8.54619331777085
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.435534067837818E-002
  (zap_snow_temperature)zqsn:  -104280566.568016
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.4647882279456
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.045126531420765E-002
  (zap_snow_temperature)zqsn:  -100862241.477342
  
 Finished writing ./history/iceh_inst.1994-10-18-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   54.4332186535541
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.460841523080889E-002
  (zap_snow_temperature)zqsn:  -72390001.7001529
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   59.4159985790204
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.741967909466278E-002
  (zap_snow_temperature)zqsn:  -68927069.3075524
  
 Finished writing ./history/iceh_inst.1994-10-18-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.3418682386325
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.495447028022634E-002
  (zap_snow_temperature)zqsn:  -64113728.4115152
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   6.69722212515759
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.651086521521686E-002
  (zap_snow_temperature)zqsn:  -105565564.567458
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.7437273423877
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.357644333957039E-002
  (zap_snow_temperature)zqsn:  -81903924.3715874
  
 Finished writing ./history/iceh_inst.1994-10-18-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.0429680894788
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.881939934548309E-002
  (zap_snow_temperature)zqsn:  -102545358.037174
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   68.8124372639638
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.569615846134066E-002
  (zap_snow_temperature)zqsn:  -62396732.3502904
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.9098962754355
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.174400603721305E-002
  (zap_snow_temperature)zqsn:  -61634020.2864978
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.590900822589
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.085375126577793E-003
  (zap_snow_temperature)zqsn:  -6952295.74631737
  
 Finished writing ./history/iceh_inst.1994-10-18-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   149.628946376099
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.245148810906253E-003
  (zap_snow_temperature)zqsn:  -6230874.84753865
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.6545025144062
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.764177712089303E-002
  (zap_snow_temperature)zqsn:  -102120353.842538
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   71.5957625472566
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.109222841544812E-002
  (zap_snow_temperature)zqsn:  -60462376.9449076
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.049899698624
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.665465053543637E-003
  (zap_snow_temperature)zqsn:  -5243340.70744996
  
 Finished writing ./history/iceh_inst.1994-10-18-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.249950262645
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.594495741748479E-003
  (zap_snow_temperature)zqsn:  -5104309.56646699
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   16.7947464931100
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.114778436280497E-002
  (zap_snow_temperature)zqsn:  -98547987.0822184
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   69.5390727394489
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.102138629232184E-002
  (zap_snow_temperature)zqsn:  -61891735.2275378
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   151.799256278780
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.315723875222912E-003
  (zap_snow_temperature)zqsn:  -4722552.87137372
  
 Finished writing ./history/iceh_inst.1994-10-18-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   152.043110944665
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.172400137089961E-003
  (zap_snow_temperature)zqsn:  -4553078.75567701
  
istep1:     31464    idate:  19941018    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   14.4170696519611
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.206967636346585E-002
  (zap_snow_temperature)zqsn:  -100200424.933280
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   80.1433204416309
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.071557790647486E-002
  (zap_snow_temperature)zqsn:  -54521995.1594754
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.752790405725
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.931071939533601E-003
  (zap_snow_temperature)zqsn:  -7534765.72382892
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.35051975744020380E+06   1.55649734893543813E+07
total ice extent(km^2) =    7.76478237599067856E+06   1.83102547838855498E+07
total ice volume (m^3) =    8.36189124330688867E+12   1.77201324073884805E+13
total snw volume (m^3) =    7.37901134724350342E+11   4.48563770749300488E+12
tot kinetic energy (J) =    1.87880732207380625E+13   1.24547032683056797E+14
rms ice speed    (m/s) =        0.06891765649973371       0.11853100147937295
average albedo         =        0.98528284820546552       0.88396083642455336
max ice volume     (m) =       10.79358474352051012       7.44701155752552335
max ice speed    (m/s) =        1.11001151021258582       0.70215569525781085
max strength    (kN/m) =      281.05215875968247019     175.35811121245515665
  
 Finished writing ./history/iceh_inst.1994-10-18-43200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   148.691354604230
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.203303894189252E-003
  (zap_snow_temperature)zqsn:  -6882482.37715198
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   75.0719166516063
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.585808883958649E-003
  (zap_snow_temperature)zqsn:  -58046519.3654666
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   138.651804924238
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.635344694583951E-003
  (zap_snow_temperature)zqsn:  -13859768.6137531
  
 Finished writing ./history/iceh_inst.1994-10-18-46800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   28.3126444758925
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.741483456873292E-002
  (zap_snow_temperature)zqsn:  -90543278.3421442
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   129.886910862646
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.532790633744388E-003
  (zap_snow_temperature)zqsn:  -19951194.6886781
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   139.466521654215
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.149228943148263E-003
  (zap_snow_temperature)zqsn:  -13293556.7807536
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.9993608940280
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.948898570308278E-002
  (zap_snow_temperature)zqsn:  -99100764.1658684
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   117.943432406046
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.923931873054168E-003
  (zap_snow_temperature)zqsn:  -28251673.3464462
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   130.341740871901
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.604897924895243E-003
  (zap_snow_temperature)zqsn:  -19635096.9288465
  
 Finished writing ./history/iceh_inst.1994-10-18-50400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   118.677849565528
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.766000302275798E-003
  (zap_snow_temperature)zqsn:  -27741268.1089496
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   130.944199566999
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.339762533114743E-003
  (zap_snow_temperature)zqsn:  -19216400.1849267
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   21.5770155958329
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.767970053132332E-002
  (zap_snow_temperature)zqsn:  -95224405.7012080
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.0405419448936
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.285587627423985E-002
  (zap_snow_temperature)zqsn:  -93512304.1591378
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   120.539590493152
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.488385638665458E-003
  (zap_snow_temperature)zqsn:  -26447395.3990693
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   132.408448043944
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.857721905824650E-003
  (zap_snow_temperature)zqsn:  -18198776.7784197
  
 Finished writing ./history/iceh_inst.1994-10-18-54000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   120.865434698079
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.457599142990798E-003
  (zap_snow_temperature)zqsn:  -26220940.1935287
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   132.682050722416
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.793319941524495E-003
  (zap_snow_temperature)zqsn:  -18008628.3889351
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.5828325869931
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.917450546637287E-002
  (zap_snow_temperature)zqsn:  -94525383.0086916
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   120.134239177292
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.541825079075594E-003
  (zap_snow_temperature)zqsn:  -26729106.4565655
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   132.133419559554
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.940859195723573E-003
  (zap_snow_temperature)zqsn:  -18389916.0745010
  
 Finished writing ./history/iceh_inst.1994-10-18-57600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.9045675935104
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.341848804642229E-002
  (zap_snow_temperature)zqsn:  -91521863.6138621
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   122.260468356519
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.920948512584893E-003
  (zap_snow_temperature)zqsn:  -25251419.7015864
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   133.756571406073
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.997685741231981E-003
  (zap_snow_temperature)zqsn:  -17261858.0042074
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.3928876869184
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.368710234045354E-002
  (zap_snow_temperature)zqsn:  -94657390.9153454
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   113.119576170728
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.436777580725810E-003
  (zap_snow_temperature)zqsn:  -31604156.9528677
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   126.536627525909
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.167633081618293E-003
  (zap_snow_temperature)zqsn:  -22279574.6020435
  
 Finished writing ./history/iceh_inst.1994-10-18-61200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   26.5571453319179
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.397809404592860E-002
  (zap_snow_temperature)zqsn:  -91763315.1372237
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   110.218801411773
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.390112544696801E-003
  (zap_snow_temperature)zqsn:  -33620137.3948463
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   124.202545876954
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.069300574533876E-002
  (zap_snow_temperature)zqsn:  -23901714.6664346
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.5843386579816
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.487321512761311E-002
  (zap_snow_temperature)zqsn:  -101474136.319476
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   24.9531157666621
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.579743654210887E-002
  (zap_snow_temperature)zqsn:  -92878083.6044852
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   78.8411502472948
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.824891626175034E-003
  (zap_snow_temperature)zqsn:  -55426977.4011350
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   96.3652375420481
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.692330661997892E-002
  (zap_snow_temperature)zqsn:  -43248087.2130274
  
 Finished writing ./history/iceh_inst.1994-10-18-64800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   16.7421978283695
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.733969449546410E-002
  (zap_snow_temperature)zqsn:  -98584507.3532397
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.8196144865870
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.714887648620578E-002
  (zap_snow_temperature)zqsn:  -94360824.3241118
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   74.5069031691880
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.108956226647048E-002
  (zap_snow_temperature)zqsn:  -58439192.4354778
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   92.1481669508517
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.957421575923516E-002
  (zap_snow_temperature)zqsn:  -46178866.9324971
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   18.5559853000040
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.749030469378447E-002
  (zap_snow_temperature)zqsn:  -97323961.3362032
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   81.9314553365449
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.276815375313590E-002
  (zap_snow_temperature)zqsn:  -53279277.1702080
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   99.3617359383147
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.160728014097971E-002
  (zap_snow_temperature)zqsn:  -41165580.7575900
  
 Finished writing ./history/iceh_inst.1994-10-18-68400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   17.1715470807167
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.960544647300059E-002
  (zap_snow_temperature)zqsn:  -98286118.2098435
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.9339847106261
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.124806150591285E-002
  (zap_snow_temperature)zqsn:  -101231139.305809
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   77.7639671793112
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.439723759949886E-002
  (zap_snow_temperature)zqsn:  -56175598.0897223
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   95.3982243706039
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.493873799373490E-002
  (zap_snow_temperature)zqsn:  -43920142.0269177
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   124.874150401407
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.017132465691066E-002
  (zap_snow_temperature)zqsn:  -23434962.9540299
  
 Finished writing ./history/iceh_inst.1994-10-18-72000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.5448002844292
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.383789363324021E-002
  (zap_snow_temperature)zqsn:  -101501614.698327
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.8684344045722
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.613536891678865E-002
  (zap_snow_temperature)zqsn:  -96411835.4575104
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   51.9213607543063
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.457628198395432E-002
  (zap_snow_temperature)zqsn:  -74135692.7029722
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   125.346273102719
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.980888036896031E-002
  (zap_snow_temperature)zqsn:  -23106847.1190724
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   153.863450420732
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.322983766465978E-003
  (zap_snow_temperature)zqsn:  -3287979.22659942
  
 Finished writing ./history/iceh_inst.1994-10-18-75600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   18.8146912352523
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.443299248920259E-002
  (zap_snow_temperature)zqsn:  -97144165.8853243
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   68.5107527016619
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.378808650326238E-002
  (zap_snow_temperature)zqsn:  -62606397.0873990
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.408325692970
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.607790975889936E-003
  (zap_snow_temperature)zqsn:  -2909301.80989991
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   23.9724481475830
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.104589925198350E-002
  (zap_snow_temperature)zqsn:  -93559627.9863928
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   156.863619911905
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.495439616893371E-004
  (zap_snow_temperature)zqsn:  -1202921.43362442
  
 Finished writing ./history/iceh_inst.1994-10-18-79200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.7320582444566
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.872569730499057E-002
  (zap_snow_temperature)zqsn:  -94421674.1612676
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   72.3464820593497
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.081317009688353E-002
  (zap_snow_temperature)zqsn:  -59940641.8983932
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.028241791114
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.697411915758727E-004
  (zap_snow_temperature)zqsn:  -1088512.52001151
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.338826519239
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.041072406069883E-003
  (zap_snow_temperature)zqsn:  -2957602.34565907
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.037944336511
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.904216874254033E-004
  (zap_snow_temperature)zqsn:  -1081769.44501177
  
 Finished writing ./history/iceh_inst.1994-10-18-82800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   25.4843851855718
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.492374602897544E-002
  (zap_snow_temperature)zqsn:  -92508861.9837313
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   29.6952107448121
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.802420824855885E-002
  (zap_snow_temperature)zqsn:  -89582422.4365705
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   154.357043417438
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.953815128244802E-004
  (zap_snow_temperature)zqsn:  -2944941.96574890
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   157.095089684718
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.276614367098774E-004
  (zap_snow_temperature)zqsn:  -1042054.57091448
  
istep1:     31488    idate:  19941019    sec:         0
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   140.663139886244
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.678285058302530E-003
  (zap_snow_temperature)zqsn:  -12461931.0418579
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.887296122481
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.004822001324861E-003
  (zap_snow_temperature)zqsn:  -7441286.94079846
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.39847269321078714E+06   1.55672992545483634E+07
total ice extent(km^2) =    7.80912205352734774E+06   1.82846346796635464E+07
total ice volume (m^3) =    8.38622833730431055E+12   1.77267493648206836E+13
total snw volume (m^3) =    7.44182424655733154E+11   4.47213564994879102E+12
tot kinetic energy (J) =    2.11486488667891953E+13   1.67138700509438000E+14
rms ice speed    (m/s) =        0.07300662614843380       0.13730426531102144
average albedo         =        0.92455681219118013       0.90529985503312282
max ice volume     (m) =       10.90646669110756761       7.39768265152225979
max ice speed    (m/s) =        1.14372983386045024       0.83499824036798376
max strength    (kN/m) =      284.85739898637257284     157.76392726467713601
  
 Finished writing ./history/iceh_inst.1994-10-19-00000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.2355025705495
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.001234124221117E-002
  (zap_snow_temperature)zqsn:  -94766770.4235195
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   37.5336230963046
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.339593667383466E-002
  (zap_snow_temperature)zqsn:  -84134882.6205302
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   139.689552586064
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.008369615657213E-003
  (zap_snow_temperature)zqsn:  -13138554.7437371
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   147.263488661290
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.429056271547936E-003
  (zap_snow_temperature)zqsn:  -7874820.65017637
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   29.0907104660855
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.943421482159614E-002
  (zap_snow_temperature)zqsn:  -90002538.0402799
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   105.299180685595
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.249968953003523E-003
  (zap_snow_temperature)zqsn:  -37039175.4071252
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   119.741858204092
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.235179019856101E-002
  (zap_snow_temperature)zqsn:  -27001803.3853199
  
 Finished writing ./history/iceh_inst.1994-10-19-03600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   29.5505656244042
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.720020062763691E-002
  (zap_snow_temperature)zqsn:  -89682947.9023516
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   22.4368958295785
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.057798479258590E-002
  (zap_snow_temperature)zqsn:  -94626806.1363595
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   107.139068130418
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.565474696170526E-003
  (zap_snow_temperature)zqsn:  -35760490.4307218
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   121.496878040750
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.117030438333847E-002
  (zap_snow_temperature)zqsn:  -25782099.6992395
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   31.0221424995802
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.697817409496715E-002
  (zap_snow_temperature)zqsn:  -88660231.4056417
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   115.046501420370
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.512212103870488E-003
  (zap_snow_temperature)zqsn:  -30264982.4428715
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   128.854344409701
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.993668733392367E-003
  (zap_snow_temperature)zqsn:  -20668807.7221460
  
 Finished writing ./history/iceh_inst.1994-10-19-07200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   23.8793900363518
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.745616659176791E-002
  (zap_snow_temperature)zqsn:  -93624301.5125362
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   21.5133648425883
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.840739386620907E-002
  (zap_snow_temperature)zqsn:  -95268641.7016980
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   110.655397228729
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.741251774511498E-003
  (zap_snow_temperature)zqsn:  -33316712.0339779
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   128.086071870389
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.961011185119860E-003
  (zap_snow_temperature)zqsn:  -21202741.7715169
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.1199164941284
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.347311400628077E-002
  (zap_snow_temperature)zqsn:  -101101920.434911
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   27.7199363247457
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.327938780358652E-002
  (zap_snow_temperature)zqsn:  -90955198.6530282
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   104.117684644909
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.156614223099605E-003
  (zap_snow_temperature)zqsn:  -37860291.5254813
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   133.844358619693
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.380903062573049E-003
  (zap_snow_temperature)zqsn:  -17200847.6464855
  
 Finished writing ./history/iceh_inst.1994-10-19-10800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.99617147926320
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.048106335775239E-002
  (zap_snow_temperature)zqsn:  -106747760.745342
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   12.4507795265177
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.170821300443917E-002
  (zap_snow_temperature)zqsn:  -101566957.244661
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   73.1706064103427
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.881239575487942E-003
  (zap_snow_temperature)zqsn:  -59367891.9569400
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   123.521682020892
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  9.109369649469724E-003
  (zap_snow_temperature)zqsn:  -24374901.4291202
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.48036964961546
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.127312202103764E-003
  (zap_snow_temperature)zqsn:  -109191172.700910
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.47131122084967
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.106064313531692E-003
  (zap_snow_temperature)zqsn:  -106417548.127734
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   47.3662189399052
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.833886840254803E-003
  (zap_snow_temperature)zqsn:  -77301425.1611447
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   114.626965404042
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.007961846770932E-002
  (zap_snow_temperature)zqsn:  -30556551.5834991
  
 Finished writing ./history/iceh_inst.1994-10-19-14400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.329196541954198
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.370891233364291E-003
  (zap_snow_temperature)zqsn:  -109991214.987273
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.90753207100075
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.060622637100044E-003
  (zap_snow_temperature)zqsn:  -108199323.361296
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   30.8738818101076
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.782219999762305E-003
  (zap_snow_temperature)zqsn:  -88763269.6196114
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   98.7509693000113
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.210155914888510E-002
  (zap_snow_temperature)zqsn:  -41590051.3558782
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.506854475384363
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.393183984109358E-003
  (zap_snow_temperature)zqsn:  -109867746.276697
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.96463844613113
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.089097240455918E-003
  (zap_snow_temperature)zqsn:  -108159635.572708
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   27.1197637516599
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.134788624868507E-003
  (zap_snow_temperature)zqsn:  -91372306.5878714
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   96.2362600100852
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.280176342374178E-002
  (zap_snow_temperature)zqsn:  -43337724.0181910
  
 Finished writing ./history/iceh_inst.1994-10-19-18000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.763425312694465
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.093379365014803E-003
  (zap_snow_temperature)zqsn:  -109689434.676184
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.54787938424105
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.914301321560582E-003
  (zap_snow_temperature)zqsn:  -107754294.785540
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   25.9023026237687
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.510273394791106E-003
  (zap_snow_temperature)zqsn:  -92218417.7225332
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   99.2106698970468
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.365697816544370E-002
  (zap_snow_temperature)zqsn:  -41270568.6349504
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.716343034809345
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.720682502817528E-003
  (zap_snow_temperature)zqsn:  -109722155.917668
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.43770050634368
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.306711134297281E-003
  (zap_snow_temperature)zqsn:  -108525846.902101
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.0851671692394
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.465440204891514E-003
  (zap_snow_temperature)zqsn:  -99736110.5207220
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   66.0249999645506
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.524992521757146E-002
  (zap_snow_temperature)zqsn:  -64333945.5246366
  
 Finished writing ./history/iceh_inst.1994-10-19-21600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  1.954670871988493E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.348245788137776E-005
  (zap_snow_temperature)zqsn:  -110206415.428374
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.528478163054090
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.308593411547982E-003
  (zap_snow_temperature)zqsn:  -109852718.246241
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.11675331144650
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.819299693626429E-003
  (zap_snow_temperature)zqsn:  -108748898.783611
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   13.9726933877152
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  4.745097205712480E-003
  (zap_snow_temperature)zqsn:  -100509257.549406
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   64.5016831598249
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.398879673037885E-002
  (zap_snow_temperature)zqsn:  -65392620.2375849
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.378522107752018
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.686154574235491E-003
  (zap_snow_temperature)zqsn:  -109956934.705555
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.61304874194215
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.083397559780010E-003
  (zap_snow_temperature)zqsn:  -109098963.385325
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   10.9497869005925
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.605833872722347E-003
  (zap_snow_temperature)zqsn:  -102610117.099826
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   53.3844708252616
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.233220729170879E-002
  (zap_snow_temperature)zqsn:  -73118860.4658597
  
 Finished writing ./history/iceh_inst.1994-10-19-25200.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.107477434712441
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.434014070077355E-003
  (zap_snow_temperature)zqsn:  -110145305.332424
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.12609903878907
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.770550719138505E-003
  (zap_snow_temperature)zqsn:  -109437383.690022
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   9.07966163313807
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.130275813042566E-003
  (zap_snow_temperature)zqsn:  -103909816.758202
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   48.3323052207736
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.185178030213210E-002
  (zap_snow_temperature)zqsn:  -76630014.5176668
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.739510704297213
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.441436944080002E-003
  (zap_snow_temperature)zqsn:  -109706054.850728
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.18101978117763
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.589694729569271E-003
  (zap_snow_temperature)zqsn:  -105229334.872477
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   40.6437840752074
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.084024412721549E-002
  (zap_snow_temperature)zqsn:  -81973382.9434124
  
 Finished writing ./history/iceh_inst.1994-10-19-28800.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.384564754703772
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.216847577219372E-003
  (zap_snow_temperature)zqsn:  -109952735.186776
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   5.76988719370204
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  2.210578935285802E-003
  (zap_snow_temperature)zqsn:  -106210043.798121
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   28.5805807948586
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.131548246732843E-002
  (zap_snow_temperature)zqsn:  -90357067.9591892
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  9.971806176750503E-002
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.072293501814587E-003
  (zap_snow_temperature)zqsn:  -110150697.941433
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.78048936869668
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.955137896376795E-003
  (zap_snow_temperature)zqsn:  -106897655.498543
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   19.7713144570340
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.141179832235411E-002
  (zap_snow_temperature)zqsn:  -96479331.8786505
  
 Finished writing ./history/iceh_inst.1994-10-19-32400.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.16132048539430
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.706974215714413E-003
  (zap_snow_temperature)zqsn:  -107327965.489061
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   18.0544673075068
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.019819949662522E-002
  (zap_snow_temperature)zqsn:  -97672506.3106289
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   3.48133140852543
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.470497107010924E-003
  (zap_snow_temperature)zqsn:  -107800544.297703
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   15.8995555154882
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.897607440315368E-003
  (zap_snow_temperature)zqsn:  -99170126.9078460
  
 Finished writing ./history/iceh_inst.1994-10-19-36000.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   2.20483633114985
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.268907315154350E-003
  (zap_snow_temperature)zqsn:  -108687682.846577
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   11.7101787230200
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  8.009474713724740E-003
  (zap_snow_temperature)zqsn:  -102081659.991076
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.08830202010089
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  1.003335941379642E-003
  (zap_snow_temperature)zqsn:  -109463651.862070
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   7.39441862893134
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  6.448829999106497E-003
  (zap_snow_temperature)zqsn:  -105081026.941265
  
 Finished writing ./history/iceh_inst.1994-10-19-39600.nc
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:  0.113849938301310
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  7.971175701503193E-004
  (zap_snow_temperature)zqsn:  -110140876.569879
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   4.11901272126431
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  5.303072564072781E-003
  (zap_snow_temperature)zqsn:  -107357368.538976
  
istep1:     31512    idate:  19941019    sec:     43200
  (zap_snow_temperature)zap_snow_temperature: temperature out of bounds!
  (zap_snow_temperature)k:           1
  (zap_snow_temperature)zTsn:   1.65906067873424
  (zap_snow_temperature)Tmin:  -100.000000000000
  (zap_snow_temperature)Tmax:  3.988893818376759E-003
  (zap_snow_temperature)zqsn:  -109066986.009493
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.44003118581917696E+06   1.55589698391264696E+07
total ice extent(km^2) =    7.84501159859105479E+06   1.82718370606465153E+07
total ice volume (m^3) =    8.41014528814475586E+12   1.77273105581276914E+13
total snw volume (m^3) =    7.50937739777497925E+11   4.47016550254995020E+12
tot kinetic energy (J) =    2.40192227761295117E+13   1.77806761404087469E+14
rms ice speed    (m/s) =        0.07768556363975954       0.14161893162749775
average albedo         =        0.98719246494522428       0.87531511445605170
max ice volume     (m) =       11.09875882763003574       7.36579355255009371
max ice speed    (m/s) =        1.13394786179314244       0.88926412240154995
max strength    (kN/m) =      290.80056271466065709     156.87046566365611966
  
 Finished writing ./history/iceh_inst.1994-10-19-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-19-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-19-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-19-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-19-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-19-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-19-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-19-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-19-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-19-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-19-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-19-82800.nc
  
istep1:     31536    idate:  19941020    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.47753608982528094E+06   1.55598027199374437E+07
total ice extent(km^2) =    7.87794955846064910E+06   1.82591668633581698E+07
total ice volume (m^3) =    8.43483914279432227E+12   1.77286674844995273E+13
total snw volume (m^3) =    7.56792624373958984E+11   4.46647809644197266E+12
tot kinetic energy (J) =    2.47014768273102148E+13   1.54773910597337187E+14
rms ice speed    (m/s) =        0.07865980987190165       0.13212826113917545
average albedo         =        0.92784769904556441       0.90803101094814931
max ice volume     (m) =       11.23535346191222750       7.31895235622322549
max ice speed    (m/s) =        1.00701499920758808       0.95703251934207356
max strength    (kN/m) =      294.86509424190666095     143.31025972094241183
  
 Finished writing ./history/iceh_inst.1994-10-20-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-39600.nc
  
istep1:     31560    idate:  19941020    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.51631114427643549E+06   1.55378315685758311E+07
total ice extent(km^2) =    7.90486068066131603E+06   1.82547359929133132E+07
total ice volume (m^3) =    8.46111647841242578E+12   1.77272817448899766E+13
total snw volume (m^3) =    7.61180336747327026E+11   4.47244198533924902E+12
tot kinetic energy (J) =    1.99983540154842734E+13   1.09261934642021359E+14
rms ice speed    (m/s) =        0.07066347039287973       0.11101272019014725
average albedo         =        0.98793194049667987       0.87783434786738335
max ice volume     (m) =       11.25306143152801930       7.29050288237756305
max ice speed    (m/s) =        0.81744884844943189       0.84814254816928591
max strength    (kN/m) =      295.41465044218267622     142.91234962506641182
  
 Finished writing ./history/iceh_inst.1994-10-20-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-20-82800.nc
  
istep1:     31584    idate:  19941021    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.55474901553986873E+06   1.55206913858200666E+07
total ice extent(km^2) =    7.93661360644527990E+06   1.82386199683062285E+07
total ice volume (m^3) =    8.49011356826150488E+12   1.77257807334545781E+13
total snw volume (m^3) =    7.64168407310092041E+11   4.47160740040210156E+12
tot kinetic energy (J) =    1.83860342387017422E+13   1.12160646850472297E+14
rms ice speed    (m/s) =        0.06763874999357603       0.11248090029662035
average albedo         =        0.93094073333752203       0.90433531142320334
max ice volume     (m) =       11.25783859664008446       7.21161911259425548
max ice speed    (m/s) =        0.59265344835520328       1.13428594101825553
max strength    (kN/m) =      295.48899005488721059     142.51931958998432037
  
 Finished writing ./history/iceh_inst.1994-10-21-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-39600.nc
  
istep1:     31608    idate:  19941021    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.59457992181032617E+06   1.54836899192292411E+07
total ice extent(km^2) =    7.96856425406600162E+06   1.82219625483650975E+07
total ice volume (m^3) =    8.52041345617824219E+12   1.77200428185740156E+13
total snw volume (m^3) =    7.66522540198167236E+11   4.47603336959099609E+12
tot kinetic energy (J) =    1.09467253375389395E+13   1.15608737203130703E+14
rms ice speed    (m/s) =        0.05209827941800060       0.11420902345988496
average albedo         =        0.98846364032819356       0.88580307807947134
max ice volume     (m) =       11.26115029897167652       7.14422828282567846
max ice speed    (m/s) =        0.56451541349362488       0.94358960579477058
max strength    (kN/m) =      295.48641049285066629     141.98594639653515515
  
 Finished writing ./history/iceh_inst.1994-10-21-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-21-82800.nc
  
istep1:     31632    idate:  19941022    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.64190924888330046E+06   1.54553577349420507E+07
total ice extent(km^2) =    8.00808117705698963E+06   1.82101857367496639E+07
total ice volume (m^3) =    8.55347658039643066E+12   1.77165781520121484E+13
total snw volume (m^3) =    7.69270186918362793E+11   4.48011065172255762E+12
tot kinetic energy (J) =    9.69587290284982813E+12   1.18416957072952781E+14
rms ice speed    (m/s) =        0.04893681874851296       0.11559378274793768
average albedo         =        0.93088580191850157       0.91165721782708276
max ice volume     (m) =       11.26480192515226264       7.08048983238098195
max ice speed    (m/s) =        0.56952783903534998       1.30933876234020663
max strength    (kN/m) =      295.52363630538428652     141.85490381046443531
  
 Finished writing ./history/iceh_inst.1994-10-22-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-39600.nc
  
istep1:     31656    idate:  19941022    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.69549839852550905E+06   1.54290565986342430E+07
total ice extent(km^2) =    8.05011140356964245E+06   1.81958179332159050E+07
total ice volume (m^3) =    8.58778078937503320E+12   1.77166199796738984E+13
total snw volume (m^3) =    7.72877449268977783E+11   4.48946797013668750E+12
tot kinetic energy (J) =    1.29408043270245703E+13   1.04717106065912750E+14
rms ice speed    (m/s) =        0.05642209015849806       0.10869211663071507
average albedo         =        0.98917780791696230       0.88904541096907486
max ice volume     (m) =       11.26315679660535807       6.92034907264175647
max ice speed    (m/s) =        0.52923215651023026       0.87153258164355396
max strength    (kN/m) =      293.99661369769194152     141.75308575000184419
  
 Finished writing ./history/iceh_inst.1994-10-22-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-22-82800.nc
  
istep1:     31680    idate:  19941023    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.74253150387459062E+06   1.54114007027309369E+07
total ice extent(km^2) =    8.09483787245294731E+06   1.81735168768730126E+07
total ice volume (m^3) =    8.62293391131860742E+12   1.77173738607804492E+13
total snw volume (m^3) =    7.77026417251473633E+11   4.49529193616906934E+12
tot kinetic energy (J) =    1.75937919557845859E+13   1.29871213847671906E+14
rms ice speed    (m/s) =        0.06565269510852087       0.12103575206362195
average albedo         =        0.93152328917539073       0.90941559968145669
max ice volume     (m) =       11.25892657450397394       6.94276904630268987
max ice speed    (m/s) =        0.63574710358164477       1.23971181423084187
max strength    (kN/m) =      290.87487690263355944     141.63730483422514794
  
 Finished writing ./history/iceh_inst.1994-10-23-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-39600.nc
  
istep1:     31704    idate:  19941023    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.78964700363803376E+06   1.53992800568808559E+07
total ice extent(km^2) =    8.13598605958475545E+06   1.81528698086596131E+07
total ice volume (m^3) =    8.65635414282645703E+12   1.77163889876813906E+13
total snw volume (m^3) =    7.82796840321966919E+11   4.49812662478010938E+12
tot kinetic energy (J) =    2.35114566068126797E+13   1.52498732997765687E+14
rms ice speed    (m/s) =        0.07574404597759467       0.13115653817265249
average albedo         =        0.98965678852449612       0.88549965580832180
max ice volume     (m) =       11.26076110192025581       6.75797629398519284
max ice speed    (m/s) =        0.60716341462532364       0.91592661055833957
max strength    (kN/m) =      290.36434338588981063     141.40493882235128353
  
 Finished writing ./history/iceh_inst.1994-10-23-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-23-82800.nc
  
istep1:     31728    idate:  19941024    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.85357807345463615E+06   1.53815006400338504E+07
total ice extent(km^2) =    8.19503451606334466E+06   1.81369371554329433E+07
total ice volume (m^3) =    8.69314817596002344E+12   1.77132639411545547E+13
total snw volume (m^3) =    7.89164657096504150E+11   4.50099642506223535E+12
tot kinetic energy (J) =    2.98858217811872617E+13   1.82804037894172750E+14
rms ice speed    (m/s) =        0.08521064072934342       0.14360620941337532
average albedo         =        0.93789650160716953       0.91317532233444942
max ice volume     (m) =       11.26528429690717203       6.78748602815583713
max ice speed    (m/s) =        0.73014208753366328       1.00065978693189361
max strength    (kN/m) =      290.48304198618569671     141.19414997625563046
  
 Finished writing ./history/iceh_inst.1994-10-24-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-39600.nc
  
istep1:     31752    idate:  19941024    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.92244721283429302E+06   1.53643200369024798E+07
total ice extent(km^2) =    8.26014401509051956E+06   1.81240422642965540E+07
total ice volume (m^3) =    8.73198182887389063E+12   1.77110467979219531E+13
total snw volume (m^3) =    7.94333152542791992E+11   4.50415453777277344E+12
tot kinetic energy (J) =    3.27414409927283750E+13   1.57903530598733750E+14
rms ice speed    (m/s) =        0.08898729685156578       0.13347145193925350
average albedo         =        0.99148505064658066       0.88460069210509573
max ice volume     (m) =       11.27186506003625333       6.60431043109949911
max ice speed    (m/s) =        0.56119400259696317       0.86807379797067763
max strength    (kN/m) =      290.77668997974308240     139.96190629313761633
  
 Finished writing ./history/iceh_inst.1994-10-24-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-24-82800.nc
  
istep1:     31776    idate:  19941025    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    7.97383908413662948E+06   1.53392282231258433E+07
total ice extent(km^2) =    8.30909379004514031E+06   1.81084849061810970E+07
total ice volume (m^3) =    8.77178548818593848E+12   1.77105768515354062E+13
total snw volume (m^3) =    7.98047827442041260E+11   4.50672209973713379E+12
tot kinetic energy (J) =    3.66291351557683281E+13   1.63898618735851656E+14
rms ice speed    (m/s) =        0.09390831614560005       0.13597999202672623
average albedo         =        0.93616899635043482       0.91055306701334038
max ice volume     (m) =       11.28387666071997586       6.52428250909820662
max ice speed    (m/s) =        0.64948648036738232       0.81067959636774212
max strength    (kN/m) =      291.39355701359801287     140.29350114511620973
  
 Finished writing ./history/iceh_inst.1994-10-25-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-39600.nc
  
istep1:     31800    idate:  19941025    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.01889293708221428E+06   1.53157367408027276E+07
total ice extent(km^2) =    8.35173408515909687E+06   1.80971170260078907E+07
total ice volume (m^3) =    8.81269588759264844E+12   1.77079085246635469E+13
total snw volume (m^3) =    8.01558562453418945E+11   4.50494338123442188E+12
tot kinetic energy (J) =    3.07594935279711680E+13   1.45858066662033750E+14
rms ice speed    (m/s) =        0.08585621419528906       0.12828909912282271
average albedo         =        0.99196546423116072       0.88069050350540856
max ice volume     (m) =       11.30621061992774656       6.45312617920700049
max ice speed    (m/s) =        0.53695309535951208       0.74396108528864446
max strength    (kN/m) =      292.54399390419075644     142.10999479962333680
  
 Finished writing ./history/iceh_inst.1994-10-25-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-25-82800.nc
  
istep1:     31824    idate:  19941026    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.05876466442962922E+06   1.52882262182055581E+07
total ice extent(km^2) =    8.38901629910227284E+06   1.80893034509136081E+07
total ice volume (m^3) =    8.85486329300333984E+12   1.77027705905415859E+13
total snw volume (m^3) =    8.04985722307451538E+11   4.50400933370167969E+12
tot kinetic energy (J) =    2.60700440264693398E+13   1.17971386813568469E+14
rms ice speed    (m/s) =        0.07885331868177717       0.11539164830188563
average albedo         =        0.93886372642728844       0.90592533673232245
max ice volume     (m) =       11.31863217618938044       6.44552485260031904
max ice speed    (m/s) =        0.42607132323920821       0.86387886252392954
max strength    (kN/m) =      293.16633077708263500     143.89469854322373976
  
 Finished writing ./history/iceh_inst.1994-10-26-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-39600.nc
  
istep1:     31848    idate:  19941026    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.10573054637592752E+06   1.52669895783269759E+07
total ice extent(km^2) =    8.43109958808160946E+06   1.80843085768084824E+07
total ice volume (m^3) =    8.89708445051106445E+12   1.76997733130114492E+13
total snw volume (m^3) =    8.08650541055840088E+11   4.50303743228755859E+12
tot kinetic energy (J) =    1.91079524291950937E+13   1.21646689261353797E+14
rms ice speed    (m/s) =        0.06734800239423565       0.11718547822482124
average albedo         =        0.99229051798966428       0.87572423058592852
max ice volume     (m) =       11.32476671915626198       6.44034813301576570
max ice speed    (m/s) =        0.40592391030967462       0.82100461120835599
max strength    (kN/m) =      293.37539195833539907     144.20970490352709703
  
 Finished writing ./history/iceh_inst.1994-10-26-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-26-82800.nc
  
istep1:     31872    idate:  19941027    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.15041005491990689E+06   1.52423967460836247E+07
total ice extent(km^2) =    8.47636038210885040E+06   1.80734479424173199E+07
total ice volume (m^3) =    8.93956908040505469E+12   1.76966996239047695E+13
total snw volume (m^3) =    8.12138529434610596E+11   4.50207949341845117E+12
tot kinetic energy (J) =    1.44844076407488223E+13   1.24352156645416094E+14
rms ice speed    (m/s) =        0.05849742338177157       0.11849191951415478
average albedo         =        0.94175391227889071       0.90534376611012957
max ice volume     (m) =       11.32842601770836666       6.43559825581912825
max ice speed    (m/s) =        0.46632617144924937       0.79723100069648245
max strength    (kN/m) =      293.42550862938622913     144.12597266426294595
  
 Finished writing ./history/iceh_inst.1994-10-27-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-39600.nc
  
istep1:     31896    idate:  19941027    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.19690032371723745E+06   1.52345618680504821E+07
total ice extent(km^2) =    8.52195894196709618E+06   1.80637843311083987E+07
total ice volume (m^3) =    8.98071322886170898E+12   1.76959467439193516E+13
total snw volume (m^3) =    8.16094102753631104E+11   4.50136658950780078E+12
tot kinetic energy (J) =    1.10101455600340645E+13   1.41546773561302156E+14
rms ice speed    (m/s) =        0.05088431607152211       0.12642221900785941
average albedo         =        0.99266689016764253       0.87389142612989479
max ice volume     (m) =       11.33027999130565355       6.43193330503284777
max ice speed    (m/s) =        0.51366950116838150       0.82479580910909733
max strength    (kN/m) =      293.26399669578597695     143.93336787166256840
  
 Finished writing ./history/iceh_inst.1994-10-27-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-27-82800.nc
  
istep1:     31920    idate:  19941028    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.24904637827044539E+06   1.52064592086040340E+07
total ice extent(km^2) =    8.57670343417431414E+06   1.80557997535305843E+07
total ice volume (m^3) =    9.02344489430908984E+12   1.76905140757064570E+13
total snw volume (m^3) =    8.20365564620436768E+11   4.49814703089639258E+12
tot kinetic energy (J) =    1.13150829212720469E+13   1.57378306446739625E+14
rms ice speed    (m/s) =        0.05146147788395124       0.13332757093850778
average albedo         =        0.94636332481273799       0.90522087088665704
max ice volume     (m) =       11.32860015430026479       6.42816263296543955
max ice speed    (m/s) =        0.54111111153043678       0.80512888570687957
max strength    (kN/m) =      291.69093276245308743     143.71586800741454226
  
 Finished writing ./history/iceh_inst.1994-10-28-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-39600.nc
  
istep1:     31944    idate:  19941028    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.31718504081536643E+06   1.51930747504785489E+07
total ice extent(km^2) =    8.64974392890631594E+06   1.80455475634994097E+07
total ice volume (m^3) =    9.06831262166878125E+12   1.76842246616631797E+13
total snw volume (m^3) =    8.25683364247552490E+11   4.50075548222115625E+12
tot kinetic energy (J) =    9.99412284806632031E+12   1.57799124637304281E+14
rms ice speed    (m/s) =        0.04824344731139329       0.13352420753768218
average albedo         =        0.99429840095751132       0.87647332292272584
max ice volume     (m) =       11.32424334701061319       6.42443970987176982
max ice speed    (m/s) =        0.57843249404766528       0.74996514331013597
max strength    (kN/m) =      289.23015841889656485     143.35953667980149362
  
 Finished writing ./history/iceh_inst.1994-10-28-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-28-82800.nc
  
istep1:     31968    idate:  19941029    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.38258803616338037E+06   1.51681678588045314E+07
total ice extent(km^2) =    8.71449575882222690E+06   1.80380710589768961E+07
total ice volume (m^3) =    9.11693728890632422E+12   1.76769810770867187E+13
total snw volume (m^3) =    8.30577255308293091E+11   4.49903974315896680E+12
tot kinetic energy (J) =    8.57047655524022461E+12   1.37913930985421500E+14
rms ice speed    (m/s) =        0.04455570946314346       0.12485335836037667
average albedo         =        0.94825959579199781       0.90400682000972432
max ice volume     (m) =       11.32232855908794633       6.42113946513836975
max ice speed    (m/s) =        0.60595094832369978       0.81511846963526013
max strength    (kN/m) =      287.55433450168669651     142.87769127178304984
  
 Finished writing ./history/iceh_inst.1994-10-29-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-39600.nc
  
istep1:     31992    idate:  19941029    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.43912803595683724E+06   1.51534913714124188E+07
total ice extent(km^2) =    8.76559428445369937E+06   1.80281107953706309E+07
total ice volume (m^3) =    9.16731727217279688E+12   1.76703978345293672E+13
total snw volume (m^3) =    8.35138323342955566E+11   4.49885976041738574E+12
tot kinetic energy (J) =    6.01749568469954492E+12   1.14586949187453500E+14
rms ice speed    (m/s) =        0.03723165665113818       0.11382523729438733
average albedo         =        0.99461350871347753       0.87564498625543652
max ice volume     (m) =       11.31994026741294590       6.41792747320375945
max ice speed    (m/s) =        0.58220666300980228       0.79738764580823918
max strength    (kN/m) =      285.63325030699138551     142.08746375915433191
  
 Finished writing ./history/iceh_inst.1994-10-29-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-29-82800.nc
  
istep1:     32016    idate:  19941030    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.48492676980752870E+06   1.51341499242319409E+07
total ice extent(km^2) =    8.81227882068360597E+06   1.80239749391745627E+07
total ice volume (m^3) =    9.21939519290689063E+12   1.76638041745251797E+13
total snw volume (m^3) =    8.40558828060638672E+11   4.49192459474587891E+12
tot kinetic energy (J) =    6.66858560418622168E+12   9.37205814464621875E+13
rms ice speed    (m/s) =        0.03908280249382359       0.10296528355616870
average albedo         =        0.95395280161373486       0.89979465863164731
max ice volume     (m) =       11.32203621333226629       6.41478330146112530
max ice speed    (m/s) =        0.60438316200623521       0.86109403626213310
max strength    (kN/m) =      285.17266460978930809     140.03665885757666842
  
 Finished writing ./history/iceh_inst.1994-10-30-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-39600.nc
  
istep1:     32040    idate:  19941030    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.52814202965603583E+06   1.51203222704478744E+07
total ice extent(km^2) =    8.85299473509829491E+06   1.80145727335695811E+07
total ice volume (m^3) =    9.27008413081640234E+12   1.76621009767602734E+13
total snw volume (m^3) =    8.46632237682174316E+11   4.49375683154843555E+12
tot kinetic energy (J) =    1.11407932219006777E+13   1.16171290953428312E+14
rms ice speed    (m/s) =        0.05037608545141142       0.11463955644410172
average albedo         =        0.99474091597654135       0.87641103506208518
max ice volume     (m) =       11.32078355949206205       6.41118017490378733
max ice speed    (m/s) =        0.55992597139108280       0.78631612418299945
max strength    (kN/m) =      284.09230212308239061     166.00464231537446835
  
 Finished writing ./history/iceh_inst.1994-10-30-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-30-82800.nc
  
istep1:     32064    idate:  19941031    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.56307710263443738E+06   1.50955667413781211E+07
total ice extent(km^2) =    8.89093050614765845E+06   1.79985596127466634E+07
total ice volume (m^3) =    9.32060963787532422E+12   1.76629732524645273E+13
total snw volume (m^3) =    8.55989228807675537E+11   4.48985855826928027E+12
tot kinetic energy (J) =    1.86055722732464844E+13   1.34958373465917016E+14
rms ice speed    (m/s) =        0.06491858746921583       0.12356372246037911
average albedo         =        0.95924917569248158       0.89989983188773959
max ice volume     (m) =       11.31714429379952414       6.40639631730077053
max ice speed    (m/s) =        0.54913100691203087       0.71064035357972455
max strength    (kN/m) =      282.23378410602822441     166.58815134024962390
  
 Finished writing ./history/iceh_inst.1994-10-31-00000.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-03600.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-07200.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-10800.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-14400.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-18000.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-21600.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-25200.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-28800.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-32400.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-36000.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-39600.nc
  
istep1:     32088    idate:  19941031    sec:     43200
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.59642512223351933E+06   1.50758402776816618E+07
total ice extent(km^2) =    8.92319007933392562E+06   1.79866743138692118E+07
total ice volume (m^3) =    9.36929144678705469E+12   1.76570570985279727E+13
total snw volume (m^3) =    8.68524158944623535E+11   4.48809658981528320E+12
tot kinetic energy (J) =    3.24809773637608125E+13   1.54615024414202062E+14
rms ice speed    (m/s) =        0.08553931700038904       0.13227893928675885
average albedo         =        0.99531400409546511       0.86757378740150093
max ice volume     (m) =       11.31125301322331644       6.40067122875977468
max ice speed    (m/s) =        0.68926065602833919       0.68823902467107356
max strength    (kN/m) =      279.10550426519637313     154.05565798678227907
  
 Finished writing ./history/iceh_inst.1994-10-31-43200.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-46800.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-50400.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-54000.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-57600.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-61200.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-64800.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-68400.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-72000.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-75600.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-79200.nc
  
 Finished writing ./history/iceh_inst.1994-10-31-82800.nc
  
istep1:     32112    idate:  19941101    sec:         0
                                             Arctic                 Antarctic
total ice area  (km^2) =    8.62822338677264377E+06   1.50554537862533033E+07
total ice extent(km^2) =    8.95375310746636428E+06   1.79820361321447417E+07
total ice volume (m^3) =    9.41773317303390234E+12   1.76456445891616211E+13
total snw volume (m^3) =    8.80629989004848145E+11   4.47936596791703613E+12
tot kinetic energy (J) =    4.45941385215709687E+13   1.65696786017076656E+14
rms ice speed    (m/s) =        0.09995606852699530       0.13698908073084504
average albedo         =        0.96510344422167604       0.89834681290607565
max ice volume     (m) =       11.26442690950162628       6.39673223716069206
max ice speed    (m/s) =        0.94639918987012417       0.86500190877780747
max strength    (kN/m) =      258.77440167936288162     141.40421005926305043
  
 Finished writing ./history/iceh_inst.1994-11-01-00000.nc
 Writing ./restart/iced.1994-11-01-00000.nc
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
  0.999947319940722        97575.1161753627      aicen
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
  0.999687034870249        75063.6491430841      aicen
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
  0.971408389780475        30784.8065691444      aicen
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
  0.966026740703225        12254.8986473404      aicen
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
  0.953292498732906        8990.02332020526      aicen
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
  0.593145815174368        36679.8981792884      vicen
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   1.27432465664076        68511.3098529619      vicen
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   2.25796614451435        53869.3490452550      vicen
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   3.48821595017831        39562.6131912209      vicen
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   10.8585336974414        64497.0262326686      vicen
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
  0.132325609711133        6438.72779708996      vsnon
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
  0.384611579107394        16344.1867177889      vsnon
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
  0.698331841369187        11950.7670602940      vsnon
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
  0.836695116867631        6655.44773684651      vsnon
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   1.35735050711446        5661.07404078995      vsnon
 (ice_write_nc_xyz) min, max, sum =  -34.3583110134333     
  6.979831563834016E-005  -5022285.77010753      Tsfcn
 (ice_write_nc_xyz) min, max, sum =  -39.0522142871544     
  4.916994195403543E-004  -5332576.38757341      Tsfcn
 (ice_write_nc_xyz) min, max, sum =  -40.0365693536527     
  4.169005387190086E-006  -5409030.73302017      Tsfcn
 (ice_write_nc_xyz) min, max, sum =  -40.3346012942291     
  2.273277687806498E-004  -5434087.10700876      Tsfcn
 (ice_write_nc_xyz) min, max, sum =  -41.2247756321099     
  1.655963108490209E-004  -5465153.91258401      Tsfcn
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   31.2918707601814        2656291.41018037      sice001
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   30.0550261565813        2194283.35912062      sice001
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   23.7458507439261        1941929.52869186      sice001
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   25.7609781057373        1798623.98711537      sice001
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   27.8184628598064        1826997.40393565      sice001
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   31.2893331356035        2134917.37811596      sice002
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   30.0369376560154        1593797.53813082      sice002
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   23.7988877967871        1404288.08458166      sice002
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   25.7880110823537        1432172.69310873      sice002
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   27.9001865506582        1500947.79629545      sice002
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   31.3391567027679        2153092.90008533      sice003
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   30.0691021370570        1425532.69156166      sice003
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   24.5055830315665        1261188.81878014      sice003
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   27.4219842724031        1351876.01982035      sice003
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   29.2166545230603        1385518.91479901      sice003
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   31.7262024842172        3175159.46025422      sice004
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   30.3653568360353        1823589.84432098      sice004
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   28.4835971364634        1467912.41029666      sice004
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   31.1148924696965        1649594.64561708      sice004
 (ice_write_nc_xyz) min, max, sum =  0.000000000000000E+000
   31.6413979982426        1713482.30222741      sice004
 (ice_write_nc_xyz) min, max, sum =  -337830245.143728     
  0.000000000000000E+000  -79897596484329.2      qice001
 (ice_write_nc_xyz) min, max, sum =  -339319791.241695     
  0.000000000000000E+000  -81257690145902.2      qice001
 (ice_write_nc_xyz) min, max, sum =  -345194102.213044     
  0.000000000000000E+000  -80201691420036.2      qice001
 (ice_write_nc_xyz) min, max, sum =  -342500038.005164     
  0.000000000000000E+000  -77532410725913.7      qice001
 (ice_write_nc_xyz) min, max, sum =  -334258988.024095     
  0.000000000000000E+000  -74907790617080.5      qice001
 (ice_write_nc_xyz) min, max, sum =  -320393751.408673     
  0.000000000000000E+000  -82034638434884.6      qice002
 (ice_write_nc_xyz) min, max, sum =  -323598438.749326     
  0.000000000000000E+000  -83605159125019.6      qice002
 (ice_write_nc_xyz) min, max, sum =  -329281603.539953     
  0.000000000000000E+000  -78911860297573.8      qice002
 (ice_write_nc_xyz) min, max, sum =  -325052520.298911     
  0.000000000000000E+000  -78683087187091.3      qice002
 (ice_write_nc_xyz) min, max, sum =  -323941181.131488     
  0.000000000000000E+000  -80094501540256.1      qice002
 (ice_write_nc_xyz) min, max, sum =  -306514930.122858     
  0.000000000000000E+000  -80340405941079.1      qice003
 (ice_write_nc_xyz) min, max, sum =  -310493632.132447     
  0.000000000000000E+000  -82962618580081.7      qice003
 (ice_write_nc_xyz) min, max, sum =  -315903238.383701     
  0.000000000000000E+000  -77806390345729.2      qice003
 (ice_write_nc_xyz) min, max, sum =  -312974967.331138     
  0.000000000000000E+000  -78688293091140.7      qice003
 (ice_write_nc_xyz) min, max, sum =  -311740720.335136     
  0.000000000000000E+000  -79571080118862.5      qice003
 (ice_write_nc_xyz) min, max, sum =  -295699709.570573     
  0.000000000000000E+000  -64761758742635.0      qice004
 (ice_write_nc_xyz) min, max, sum =  -302127956.746874     
  0.000000000000000E+000  -75956121366583.9      qice004
 (ice_write_nc_xyz) min, max, sum =  -303001792.603019     
  0.000000000000000E+000  -74862370445026.0      qice004
 (ice_write_nc_xyz) min, max, sum =  -305407558.498137     
  0.000000000000000E+000  -72602629195840.2      qice004
 (ice_write_nc_xyz) min, max, sum =  -298700134.253009     
  0.000000000000000E+000  -70779176465781.1      qice004
 (ice_write_nc_xyz) min, max, sum =  -128148121.002892     
  0.000000000000000E+000  -35206781070253.1      qsno001
 (ice_write_nc_xyz) min, max, sum =  -129276666.435882     
  0.000000000000000E+000  -35337606662896.7      qsno001
 (ice_write_nc_xyz) min, max, sum =  -130664696.261132     
  0.000000000000000E+000  -35044193933959.5      qsno001
 (ice_write_nc_xyz) min, max, sum =  -130934474.916358     
  0.000000000000000E+000  -34678522616944.8      qsno001
 (ice_write_nc_xyz) min, max, sum =  -132080056.494344     
  0.000000000000000E+000  -34035295357402.9      qsno001
 (ice_write_nc_xy) min, max, sum = -0.739648272245692     
  0.783748307385947       -5343.59536049207      uvel
 (ice_write_nc_xy) min, max, sum = -0.484603194453707     
  0.898818509102535        2840.68460862302      vvel
 (ice_write_nc_xy) min, max, sum = -0.799079463946590     
  0.785766451976385       -5327.30324236871      uvelE
 (ice_write_nc_xy) min, max, sum = -0.558252807497236     
  0.913069335645420        2833.14255578582      vvelN
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
   1094.02844238281        160362148.854433      scale_factor
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
   306.327963867188        49869243.2810981      swvdr
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
   262.566826171875        42745065.6695140      swvdf
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
   339.148817138672        55212376.4897874      swidr
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
   185.984835205078        30277754.8492384      swidf
 (ice_write_nc_xy) min, max, sum =  -2.48951012015012     
   2.28109935972419        6561.63649016584      strocnxT
 (ice_write_nc_xy) min, max, sum =  -2.00763642806499     
   3.25154941520862       -4685.39345145762      strocnyT
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stressp_1
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stressp_3
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stressp_2
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stressp_4
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stressm_1
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stressm_3
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stressm_2
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stressm_4
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stress12_1
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stress12_3
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stress12_2
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
  0.000000000000000E+000  0.000000000000000E+000 stress12_4
 (ice_write_nc_xy) min, max, sum =  -188846.219260571     
   71197.8048418945       -1911558584.39969      stresspT
 (ice_write_nc_xy) min, max, sum =  -76813.8953026090     
   113956.120496523        112469122.501898      stressmT
 (ice_write_nc_xy) min, max, sum =  -44951.9226034929     
   31102.3180092535       -44337590.0661976      stress12U
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
   1.00000000000000        267021.000000000      iceumask
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
   1.00000000000000        262249.000000000      icenmask
 (ice_write_nc_xy) min, max, sum =  0.000000000000000E+000
   1.00000000000000        262274.000000000      iceemask
 (ice_write_nc_xy) min, max, sum =  -1.93975986923156     
   31.5495570653776        10475351.0857694      sst
 (ice_write_nc_xy) min, max, sum =  -1000.00000000000     
   444.036243673448       -903719417.472777      frzmlt
Restart read/written    32112    1994-11-01-00000

Timing information:

Timer   1:     Total    4362.46 seconds
Timer   2:  TimeLoop    4348.39 seconds
Timer   3:  Dynamics    1008.62 seconds
Timer   4: Advection      38.08 seconds
Timer   5:    Column     132.17 seconds
Timer   6:    Thermo     123.38 seconds
Timer   7: Shortwave      29.05 seconds
Timer   8:   Ridging      15.19 seconds
Timer   9:  FloeSize       0.00 seconds
Timer  10:  Coupling    3082.95 seconds
Timer  11: ReadWrite    2620.18 seconds
Timer  12:     Diags      24.30 seconds
Timer  13:   History    2614.12 seconds
Timer  14:     Bound    1069.54 seconds
Timer  15: Bundbound     115.55 seconds
Timer  16:       BGC       0.00 seconds
Timer  17:   Forcing    3082.63 seconds
Timer  18: evp1dcore       0.00 seconds
Timer  19:       evp     948.81 seconds
Timer  20:  UpdState      91.70 seconds
  
 CICE COMPLETED SUCCESSFULLY 
  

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
 npt_unit         =  d
 npt              =      10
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
 (init_tides_metadata) tide_nconst =           10
 (init_tides_metadata) tide grid   =         1080        1440
 (init_tides_metadata) constituent_order = m2 s2 n2 k2 k1 o1 p1 q1 mf mm
 (init_tides_metadata) omega(1) =   1.405188959324732E-004
 (init_tides_metadata) phase(1) =    1.73155754600000     
 (init_tides_metadata) alpha(1) =   0.693000018596649     
 (init_tides_metadata) amplitude(1) =   0.244100000000000     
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
  
 (calc_timesteps) modified npt from        10 d with dt=       1800.00
 (calc_timesteps)                to       480 1 with dt=       1800.00
 (calc_timesteps) start time is  1994-10-01:00000
 (calc_timesteps)   end time is  1994-10-11:00000
  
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
total ice area  (km^2) =    6.24120852926589176E+06   1.65477170956985932E+07
total ice extent(km^2) =    6.86148830222018342E+06   1.89226336416386478E+07
total ice volume (m^3) =    7.91282162472876074E+12   1.82601893457634687E+13
total snw volume (m^3) =    5.39504755148885376E+11   4.60365037936230469E+12
tot kinetic energy (J) =    3.10454523457470781E+13   1.46230874556251750E+14
rms ice speed    (m/s) =        0.09139027197957207       0.12654325049159720
average albedo         =        0.95399418895112209       0.90582468357650336
max ice volume     (m) =       13.95997535649546606       8.41822600577253333
max ice speed    (m/s) =        0.94059825084703708       0.62413142335206528
max strength    (kN/m) =      239.39513032289514172     226.20823106581983097
  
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
total ice area  (km^2) =    6.21915703758110851E+06   1.64690660062306747E+07
total ice extent(km^2) =    6.86468343894446641E+06   1.88891996791756675E+07
total ice volume (m^3) =    7.90129176277836621E+12   1.82070708414224844E+13
total snw volume (m^3) =    5.42593768513341003E+11   4.58916984241239941E+12
tot kinetic energy (J) =    3.66897961336150312E+13   1.38769938477281562E+14
rms ice speed    (m/s) =        0.09941521523877608       0.12345367598003153
average albedo         =        0.88833182533189481       0.91800809067397926
max ice volume     (m) =       13.94392417604473522       8.35587451914210888
max ice speed    (m/s) =        0.89118797170087272       0.62575927222342675
max strength    (kN/m) =      236.24645660581720108     224.07528589088553872
  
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
total ice area  (km^2) =    6.20464644335396029E+06   1.63990551226852760E+07
total ice extent(km^2) =    6.86415059596110228E+06   1.88641004743967429E+07
total ice volume (m^3) =    7.89751615250208301E+12   1.81563158496005469E+13
total snw volume (m^3) =    5.45492676789655273E+11   4.58081435722402148E+12
tot kinetic energy (J) =    3.00005587655250117E+13   1.36758735474122156E+14
rms ice speed    (m/s) =        0.08991210672116359       0.12272203065668724
average albedo         =        0.96211465610034819       0.90596809903763476
max ice volume     (m) =       13.46533407711570440       8.31082632453591685
max ice speed    (m/s) =        0.93880174874617983       0.71380537598034899
max strength    (kN/m) =      155.16653395520683034     222.26279190170336619
  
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
total ice area  (km^2) =    6.20032298167366255E+06   1.63263218234183509E+07
total ice extent(km^2) =    6.86272078957351856E+06   1.88268380047994405E+07
total ice volume (m^3) =    7.89853718467581250E+12   1.81051402460660234E+13
total snw volume (m^3) =    5.48646680388955933E+11   4.56879794924589258E+12
tot kinetic energy (J) =    2.94050269307910156E+13   1.27431434316876062E+14
rms ice speed    (m/s) =        0.08900337100992994       0.11862948808972734
average albedo         =        0.89294502553840260       0.91795432165098556
max ice volume     (m) =       11.10227023632098309       8.27987408401996916
max ice speed    (m/s) =        1.12753314571380803       0.73925848481185596
max strength    (kN/m) =      154.99248616455375327     220.60083416490618902
  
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
total ice area  (km^2) =    6.20135334401131608E+06   1.62629365611931514E+07
total ice extent(km^2) =    6.86268648411130160E+06   1.87972058344370537E+07
total ice volume (m^3) =    7.90107288787667871E+12   1.80581906780345859E+13
total snw volume (m^3) =    5.50966735426834595E+11   4.56243872754212891E+12
tot kinetic energy (J) =    2.72721391207347266E+13   1.39129593472413937E+14
rms ice speed    (m/s) =        0.08569685427682451       0.12410983152430209
average albedo         =        0.96608626908374262       0.90580288643123064
max ice volume     (m) =        9.99009076133223495       8.23642749491705217
max ice speed    (m/s) =        0.77193473221722586       0.76822580983173194
max strength    (kN/m) =      155.34735739280785083     218.82964764801317870
  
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
total ice area  (km^2) =    6.22280613093898073E+06   1.62088989922385067E+07
total ice extent(km^2) =    6.87641590201194491E+06   1.87736079493899457E+07
total ice volume (m^3) =    7.90607238740606543E+12   1.80173041904015234E+13
total snw volume (m^3) =    5.52891641039115234E+11   4.54959675375193457E+12
tot kinetic energy (J) =    3.10349132553970000E+13   1.42817885182768375E+14
rms ice speed    (m/s) =        0.09138564662780099       0.12588962086677524
average albedo         =        0.89520618252870132       0.91405895152953531
max ice volume     (m) =       10.01511649334446474       8.16618517436813462
max ice speed    (m/s) =        0.96777468272115041       0.76151052978926193
max strength    (kN/m) =      156.69563954854677945     216.20028562378419679
  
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
total ice area  (km^2) =    6.25631845231367741E+06   1.61733636479970068E+07
total ice extent(km^2) =    6.90499189590306208E+06   1.87655759832271971E+07
total ice volume (m^3) =    7.91175350527508398E+12   1.79811584507018477E+13
total snw volume (m^3) =    5.56346974287390381E+11   4.54366473931246289E+12
tot kinetic energy (J) =    3.48289960684262227E+13   1.33921443286181812E+14
rms ice speed    (m/s) =        0.09676933524287382       0.12202449796077754
average albedo         =        0.96867130469676310       0.89678701756181101
max ice volume     (m) =        9.56207911966354729       8.09675029661963919
max ice speed    (m/s) =        1.01412750178866662       0.73549716516288255
max strength    (kN/m) =      157.29308692545779991     213.64452449225109376
  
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
total ice area  (km^2) =    6.29506165728247724E+06   1.61368066618792173E+07
total ice extent(km^2) =    6.92957328817831632E+06   1.87396088287770376E+07
total ice volume (m^3) =    7.91989024990614453E+12   1.79489424275010586E+13
total snw volume (m^3) =    5.62160533267093506E+11   4.53637824872561719E+12
tot kinetic energy (J) =    3.83513418209977812E+13   1.29076492348941844E+14
rms ice speed    (m/s) =        0.10148080876872670       0.11990341136265006
average albedo         =        0.89285895501069334       0.91566841166424706
max ice volume     (m) =        8.56437859440168836       8.04487801847872142
max ice speed    (m/s) =        0.99425430242684265       0.77511369093791405
max strength    (kN/m) =      158.25374484859347035     211.14030852089808832
  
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
total ice area  (km^2) =    6.32267117442645691E+06   1.61149746418816876E+07
total ice extent(km^2) =    6.94259801193341799E+06   1.87253022901517488E+07
total ice volume (m^3) =    7.92978932795389063E+12   1.79282320543071562E+13
total snw volume (m^3) =    5.69123789884680908E+11   4.53234398197111621E+12
tot kinetic energy (J) =    3.89472322436485703E+13   1.13497674478346031E+14
rms ice speed    (m/s) =        0.10218815181810910       0.11249865981495426
average albedo         =        0.97407781029711227       0.89648806937039371
max ice volume     (m) =        8.49450908437811236       8.01888127636020087
max ice speed    (m/s) =        0.95534788594252240       0.79699702240354908
max strength    (kN/m) =      194.23253786157863487     209.04605662419550072
  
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
total ice area  (km^2) =    6.36458554646293167E+06   1.60753198242976759E+07
total ice extent(km^2) =    6.97764719835082255E+06   1.87032669773365892E+07
total ice volume (m^3) =    7.94422203408799902E+12   1.79090522200960039E+13
total snw volume (m^3) =    5.76685388852921875E+11   4.52140828253323535E+12
tot kinetic energy (J) =    4.42442190769961328E+13   1.14627162149899875E+14
rms ice speed    (m/s) =        0.10880104905818691       0.11312391191178846
average albedo         =        0.89577717366473764       0.92355091323593530
max ice volume     (m) =        8.52274574079185498       8.00547291716164366
max ice speed    (m/s) =        1.18508991970257749       0.79077168962959776
max strength    (kN/m) =      195.35642011437070664     206.62382816104974381
  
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
total ice area  (km^2) =    6.42318277996303327E+06   1.60383602458692547E+07
total ice extent(km^2) =    7.02022622313623782E+06   1.86796927763673179E+07
total ice volume (m^3) =    7.96017309692598438E+12   1.78836859009952578E+13
total snw volume (m^3) =    5.88126833700540039E+11   4.51272360732182031E+12
tot kinetic energy (J) =    5.56097325221678828E+13   1.03988869828698312E+14
rms ice speed    (m/s) =        0.12182776852322258       0.10782537910717736
average albedo         =        0.97686148465635414       0.89809837284604654
max ice volume     (m) =        8.55735540829411612       7.98503946755869709
max ice speed    (m/s) =        1.36729208441610561       0.79252243004605749
max strength    (kN/m) =      195.31129236062290033     204.37817012140106954
  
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
total ice area  (km^2) =    6.45742262137792725E+06   1.60006859121109042E+07
total ice extent(km^2) =    7.04269865460054483E+06   1.86592806551702172E+07
total ice volume (m^3) =    7.97374017774599023E+12   1.78679339406651289E+13
total snw volume (m^3) =    5.99663879853547852E+11   4.51073392084693848E+12
tot kinetic energy (J) =    6.98065424124057344E+13   1.22009793437415734E+14
rms ice speed    (m/s) =        0.13634795258366847       0.11684450668442745
average albedo         =        0.89508305509972486       0.92473396760301696
max ice volume     (m) =        8.76878501323673731       7.96083327747564606
max ice speed    (m/s) =        1.27821254416715546       0.77239382524736988
max strength    (kN/m) =      205.93696260698939682     202.83329189442156348
  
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
total ice area  (km^2) =    6.49949562777784560E+06   1.59672988758610897E+07
total ice extent(km^2) =    7.07475767372878734E+06   1.86345359236928262E+07
total ice volume (m^3) =    7.98699037192915234E+12   1.78474339828379609E+13
total snw volume (m^3) =    6.08302407991773682E+11   4.50209957682776367E+12
tot kinetic energy (J) =    8.33107075848960625E+13   1.45465597022765500E+14
rms ice speed    (m/s) =        0.14880504005323431       0.12765983012215343
average albedo         =        0.97742685955841546       0.89625435077510807
max ice volume     (m) =        8.59589638846883375       7.93806085481523116
max ice speed    (m/s) =        1.19318740093188014       0.82955990172349237
max strength    (kN/m) =      209.35963716169925419     201.01249572778380070
  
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
total ice area  (km^2) =    6.53759701550053153E+06   1.59454336603240967E+07
total ice extent(km^2) =    7.10384895851634536E+06   1.86126532374419160E+07
total ice volume (m^3) =    8.00193716564773047E+12   1.78223766613879492E+13
total snw volume (m^3) =    6.15635820869594116E+11   4.50071526831418555E+12
tot kinetic energy (J) =    8.71327814057407812E+13   1.58012019504522375E+14
rms ice speed    (m/s) =        0.15201734852642490       0.13313873239654811
average albedo         =        0.89711792900527532       0.92527923778232801
max ice volume     (m) =        8.88604951811131194       7.92340800096244902
max ice speed    (m/s) =        1.29755290275757162       0.84945557412106720
max strength    (kN/m) =      199.26129722250348664     199.32692294847876724
  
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
total ice area  (km^2) =    6.58092328048692085E+06   1.59223746993691828E+07
total ice extent(km^2) =    7.12782065402080677E+06   1.85958472055103481E+07
total ice volume (m^3) =    8.01937988579325879E+12   1.78018860014636328E+13
total snw volume (m^3) =    6.23962337358689209E+11   4.50442845999011426E+12
tot kinetic energy (J) =    5.99290480881472656E+13   1.42542446492298937E+14
rms ice speed    (m/s) =        0.12591631699183278       0.12651601384205818
average albedo         =        0.97658673483201663       0.89790483483600003
max ice volume     (m) =        9.30517647735089604       7.90619138873024685
max ice speed    (m/s) =        1.03715719945399387       0.87515665776313556
max strength    (kN/m) =      204.80721808878638512     197.28904201523855022
  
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
total ice area  (km^2) =    6.61367755866782181E+06   1.58884884513746705E+07
total ice extent(km^2) =    7.15436941319872066E+06   1.85760287497545369E+07
total ice volume (m^3) =    8.03694321947235938E+12   1.77874437227466562E+13
total snw volume (m^3) =    6.32351597669950439E+11   4.50487714709469922E+12
tot kinetic energy (J) =    4.23947371630493828E+13   1.33916714975939594E+14
rms ice speed    (m/s) =        0.10577373167877793       0.12267342964463487
average albedo         =        0.90047364215324455       0.92367635797624370
max ice volume     (m) =        9.78070689661619141       7.87694243467949651
max ice speed    (m/s) =        0.99576021265021852       0.77227291479880156
max strength    (kN/m) =      235.43003485267195174     195.61796883349038012
  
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
total ice area  (km^2) =    6.65224305508276168E+06   1.58510331603474300E+07
total ice extent(km^2) =    7.18052086365878675E+06   1.85500182591431476E+07
total ice volume (m^3) =    8.05478658048968945E+12   1.77725711653055391E+13
total snw volume (m^3) =    6.38858937365447754E+11   4.49873072740688379E+12
tot kinetic energy (J) =    3.58423693028748516E+13   1.53774270674003750E+14
rms ice speed    (m/s) =        0.09713829947818479       0.13151224149168073
average albedo         =        0.97599563635124242       0.89747114412042950
max ice volume     (m) =        9.80032027123517047       7.84812648726105166
max ice speed    (m/s) =        0.80221163401454965       0.78691584037378048
max strength    (kN/m) =      236.44656312379603946     194.32906105255352713
  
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
total ice area  (km^2) =    6.69475394575078320E+06   1.58134871186419725E+07
total ice extent(km^2) =    7.21868795668649580E+06   1.85405203278794102E+07
total ice volume (m^3) =    8.07202006637073828E+12   1.77563713392598125E+13
total snw volume (m^3) =    6.43984836166177612E+11   4.49483389914956152E+12
tot kinetic energy (J) =    3.48572958252081914E+13   1.84391559658531469E+14
rms ice speed    (m/s) =        0.09568404168911844       0.14407613859453972
average albedo         =        0.90524177893380109       0.91508239328303442
max ice volume     (m) =        9.84547567950631830       7.80360074343758647
max ice speed    (m/s) =        1.00661406390165475       0.88794895295866305
max strength    (kN/m) =      238.74219205686588907     192.59214303968892068
  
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
total ice area  (km^2) =    6.73576958525483962E+06   1.57962131917853244E+07
total ice extent(km^2) =    7.24677344062612951E+06   1.85292247586040087E+07
total ice volume (m^3) =    8.08833582020676074E+12   1.77399879690938789E+13
total snw volume (m^3) =    6.49666692489356567E+11   4.49284933887999805E+12
tot kinetic energy (J) =    3.23008609626004766E+13   2.14309567079202000E+14
rms ice speed    (m/s) =        0.09200683897481619       0.15539392584319123
average albedo         =        0.97775653781705107       0.90266239183736974
max ice volume     (m) =        9.87788703857424899       7.77102178426726109
max ice speed    (m/s) =        0.80013959990532779       0.70334598917399627
max strength    (kN/m) =      239.93974846328771378     191.12223830810395953
  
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
total ice area  (km^2) =    6.77995054735720158E+06   1.57749978688332494E+07
total ice extent(km^2) =    7.27403712925216090E+06   1.85198570866334066E+07
total ice volume (m^3) =    8.10407814972751465E+12   1.77261153367518984E+13
total snw volume (m^3) =    6.55862207975391968E+11   4.49270191800536328E+12
tot kinetic energy (J) =    3.60482592117037344E+13   2.29603752210100437E+14
rms ice speed    (m/s) =        0.09709274483937991       0.16090110477774924
average albedo         =        0.91029088608202058       0.91339527864558412
max ice volume     (m) =        9.89423953776164211       7.73455085386206154
max ice speed    (m/s) =        0.88140248172823865       0.68798529299340394
max strength    (kN/m) =      240.49568859684501376     189.53800285647906776
  
 Finished writing ./history/iceh_inst.1994-10-11-00000.nc

Timing information:

Timer   1:     Total    1410.19 seconds
Timer   2:  TimeLoop    1395.27 seconds
Timer   3:  Dynamics     319.95 seconds
Timer   4: Advection      11.87 seconds
Timer   5:    Column      42.59 seconds
Timer   6:    Thermo      39.65 seconds
Timer   7: Shortwave       8.92 seconds
Timer   8:   Ridging       4.61 seconds
Timer   9:  FloeSize       0.00 seconds
Timer  10:  Coupling    1010.68 seconds
Timer  11: ReadWrite     840.67 seconds
Timer  12:     Diags       8.25 seconds
Timer  13:   History     841.04 seconds
Timer  14:     Bound     338.68 seconds
Timer  15: Bundbound      37.07 seconds
Timer  16:       BGC       0.00 seconds
Timer  17:   Forcing    1011.51 seconds
Timer  18: evp1dcore       0.00 seconds
Timer  19:       evp     301.60 seconds
Timer  20:  UpdState      28.75 seconds
  
 CICE COMPLETED SUCCESSFULLY 
  

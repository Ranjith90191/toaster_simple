class toaster_base_test extends uvm_test;
  `uvm_component_utils(toaster_base_test)

  toaster_env env;
  toaster_env_config cfg;

  function new(string name = "toaster_base_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    cfg = toaster_env_config::type_id::create("cfg");
    uvm_config_db#(toaster_env_config)::set(this, "*", "cfg", cfg);
    env = toaster_env::type_id::create("env", this);
  endfunction

  function void end_of_elaboration_phase(uvm_phase phase);
    uvm_top.print_topology();
  endfunction
endclass

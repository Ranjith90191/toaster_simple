class toaster_env_config extends uvm_object;
  `uvm_object_utils(toaster_env_config)

  uvm_active_passive_enum reset_agent_is_active = UVM_ACTIVE;
  uvm_active_passive_enum temp_agent_is_active = UVM_ACTIVE;
  uvm_active_passive_enum toaster_agent_is_active = UVM_ACTIVE;

  function new(string name = "toaster_env_config");
    super.new(name);
  endfunction
endclass

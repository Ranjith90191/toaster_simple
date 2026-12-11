class toaster_env extends uvm_env;
  `uvm_component_utils(toaster_env)

  toaster_env_config cfg;
  reset_agent rst_agt;
  temperature_agent temp_agt;
  toaster_agent tstr_agt;
  toaster_virtual_sequencer vseqr;
  toaster_scoreboard sb;
  toaster_coverage cov;

  function new(string name = "toaster_env", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(toaster_env_config)::get(this, "", "cfg", cfg)) begin
      cfg = toaster_env_config::type_id::create("cfg");
    end

    uvm_config_db#(uvm_active_passive_enum)::set(this, "rst_agt",  "is_active", cfg.reset_agent_is_active);
    uvm_config_db#(uvm_active_passive_enum)::set(this, "temp_agt", "is_active", cfg.temp_agent_is_active);
    uvm_config_db#(uvm_active_passive_enum)::set(this, "tstr_agt", "is_active", cfg.toaster_agent_is_active);

    rst_agt  = reset_agent::type_id::create("rst_agt", this);
    temp_agt = temperature_agent::type_id::create("temp_agt", this);
    tstr_agt = toaster_agent::type_id::create("tstr_agt", this);
    vseqr = toaster_virtual_sequencer::type_id::create("vseqr", this);
    sb = toaster_scoreboard::type_id::create("sb", this);
    cov = toaster_coverage::type_id::create("cov", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    vseqr.rst_seqr = rst_agt.seqr;
    vseqr.temp_seqr = temp_agt.seqr;
    vseqr.tstr_seqr = tstr_agt.seqr;

    rst_agt.mon.rst_broadcast.connect(sb.rst_imp);
    temp_agt.mon.temp_broadcast.connect(sb.temp_imp);
    tstr_agt.mon.ap.connect(sb.tstr_imp);
    tstr_agt.mon.ap.connect(cov.analysis_export);
  endfunction
endclass

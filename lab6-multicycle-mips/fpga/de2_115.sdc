# de2_115.sdc - timing constraints for Terasic DE2-115
create_clock -name clk50 -period 20.000 [get_ports CLOCK_50]
derive_clock_uncertainty

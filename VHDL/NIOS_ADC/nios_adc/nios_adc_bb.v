
module nios_adc (
	clk_clk,
	reset_reset_n,
	adc_driver_0_rxif_rxif,
	adc_driver_0_adc_clk_adc_clk,
	adc_driver_0_adc_cs_n_adc_cs_n,
	adc_driver_0_adc_dout_adc_dout,
	adc_driver_0_data_out_data_out);	

	input		clk_clk;
	input		reset_reset_n;
	output		adc_driver_0_rxif_rxif;
	output		adc_driver_0_adc_clk_adc_clk;
	output		adc_driver_0_adc_cs_n_adc_cs_n;
	input		adc_driver_0_adc_dout_adc_dout;
	output	[11:0]	adc_driver_0_data_out_data_out;
endmodule

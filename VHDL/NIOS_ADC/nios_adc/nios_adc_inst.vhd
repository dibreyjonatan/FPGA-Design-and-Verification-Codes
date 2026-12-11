	component nios_adc is
		port (
			clk_clk                        : in  std_logic                     := 'X'; -- clk
			reset_reset_n                  : in  std_logic                     := 'X'; -- reset_n
			adc_driver_0_rxif_rxif         : out std_logic;                            -- rxif
			adc_driver_0_adc_clk_adc_clk   : out std_logic;                            -- adc_clk
			adc_driver_0_adc_cs_n_adc_cs_n : out std_logic;                            -- adc_cs_n
			adc_driver_0_adc_dout_adc_dout : in  std_logic                     := 'X'; -- adc_dout
			adc_driver_0_data_out_data_out : out std_logic_vector(11 downto 0)         -- data_out
		);
	end component nios_adc;

	u0 : component nios_adc
		port map (
			clk_clk                        => CONNECTED_TO_clk_clk,                        --                   clk.clk
			reset_reset_n                  => CONNECTED_TO_reset_reset_n,                  --                 reset.reset_n
			adc_driver_0_rxif_rxif         => CONNECTED_TO_adc_driver_0_rxif_rxif,         --     adc_driver_0_rxif.rxif
			adc_driver_0_adc_clk_adc_clk   => CONNECTED_TO_adc_driver_0_adc_clk_adc_clk,   --  adc_driver_0_adc_clk.adc_clk
			adc_driver_0_adc_cs_n_adc_cs_n => CONNECTED_TO_adc_driver_0_adc_cs_n_adc_cs_n, -- adc_driver_0_adc_cs_n.adc_cs_n
			adc_driver_0_adc_dout_adc_dout => CONNECTED_TO_adc_driver_0_adc_dout_adc_dout, -- adc_driver_0_adc_dout.adc_dout
			adc_driver_0_data_out_data_out => CONNECTED_TO_adc_driver_0_data_out_data_out  -- adc_driver_0_data_out.data_out
		);


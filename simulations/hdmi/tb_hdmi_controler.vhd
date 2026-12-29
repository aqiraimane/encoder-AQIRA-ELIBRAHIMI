library ieee;
use ieee.std_logic_1164.all;

entity tb_hdmi_controler is
end entity tb_hdmi_controler;

architecture sim of tb_hdmi_controler is
	constant C_PERIOD : time := 37 ns;   -- ~27 MHz

	signal s_clk     : std_logic := '0';
	signal s_rst_n   : std_logic := '0';
	signal s_hs      : std_logic;
	signal s_vs      : std_logic;
	signal s_de      : std_logic;
	signal s_pix_en  : std_logic;
	signal s_address : natural range 0 to (720 * 480 - 1);
	signal s_x       : natural range 0 to 719;
	signal s_y       : natural range 0 to 479;

	signal s_pix_count : natural := 0;   -- nombre de pixels actifs vus depuis le debut
begin

	uut : entity work.hdmi_controler
		port map (
			i_clk           => s_clk,
			i_rst_n         => s_rst_n,
			o_hdmi_hs       => s_hs,
			o_hdmi_vs       => s_vs,
			o_hdmi_de       => s_de,
			o_pixel_en      => s_pix_en,
			o_pixel_address => s_address,
			o_x_counter     => s_x,
			o_y_counter     => s_y
		);

	s_clk <= not s_clk after C_PERIOD / 2;

	s_rst_n <= '0', '1' after 5 * C_PERIOD;

	-- Compte les pixels actifs
	p_count : process(s_clk)
	begin
		if rising_edge(s_clk) then
			if (s_pix_en = '1') then
				s_pix_count <= s_pix_count + 1;
			end if;
		end if;
	end process p_count;

	-- Duree d'une ligne et largeur de la zone active
	p_line : process
		variable t1, t2 : time;
	begin
		wait until s_rst_n = '1';
		wait until falling_edge(s_hs);   -- 1er front : artefact du reset, ignore
		wait until falling_edge(s_hs);
		t1 := now;
		wait until falling_edge(s_hs);
		t2 := now;
		assert (t2 - t1) = 858 * C_PERIOD
			report "ERREUR : une ligne doit durer 858 cycles" severity error;
		report "Duree d'une ligne : " & time'image(t2 - t1);

		wait until rising_edge(s_de);
		t1 := now;
		wait until falling_edge(s_de);
		t2 := now;
		assert (t2 - t1) = 720 * C_PERIOD
			report "ERREUR : DE doit rester haut 720 cycles" severity error;
		report "Largeur de DE : " & time'image(t2 - t1);
		wait;
	end process p_line;

	-- Duree d'une image et nombre de pixels actifs par image
	p_frame : process
		variable t1, t2 : time;
		variable n1, n2 : natural;
	begin
		wait until s_rst_n = '1';
		wait until falling_edge(s_vs);   -- 1er front : artefact du reset, ignore
		wait until falling_edge(s_vs);
		t1 := now;
		n1 := s_pix_count;
		wait until falling_edge(s_vs);
		t2 := now;
		n2 := s_pix_count;
		assert (t2 - t1) = 525 * 858 * C_PERIOD
			report "ERREUR : une image doit durer 525 lignes de 858 cycles" severity error;
		assert (n2 - n1) = 720 * 480
			report "ERREUR : une image doit contenir 345600 pixels actifs" severity error;
		report "Duree d'une image : " & time'image(t2 - t1);
		report "Pixels actifs par image : " & integer'image(n2 - n1);
		wait;
	end process p_frame;

end architecture sim;

module master_frame (  // DO NOT REMOVE IO PORTS
    // 50 MHz System Clock (50 MHz 50% Duty Cycle)
    input wire CLK,

    // Push Buttons (Active-Low when pressed; external 10k pull-ups on board)
    input wire RESET,
    input wire KEY1,
    input wire KEY2,
    input wire KEY3,
    input wire KEY4,

    // User LEDs (Active-High: Logic 1 = ON, Logic 0 = OFF)
    output wire LED0,
    output wire LED1,
    output wire LED2,
    output wire LED3,

    // 6-Digit 7-Segment Displays (Common Anode; DIG and SEL are Active-Low)
    output wire DIG0,  // Segment A
    output wire DIG1,  // Segment B
    output wire DIG2,  // Segment C
    output wire DIG3,  // Segment D
    output wire DIG4,  // Segment E
    output wire DIG5,  // Segment F
    output wire DIG6,  // Segment G
    output wire DIG7,  // Segment DP
    output wire SEL0,  // Digit 1 select
    output wire SEL1,  // Digit 2 select
    output wire SEL2,  // Digit 3 select
    output wire SEL3,  // Digit 4 select
    output wire SEL4,  // Digit 5 select
    output wire SEL5,  // Digit 6 select

    // Buzzer (Active-Low: Logic 0 = ON, Logic 1 = OFF; jumper CB1)
    output wire BUZZER,

    // USB UART (CP2102GM)
    input  wire RXD,
    output wire TXD,

    // SPI Flash (M25P16, 16 Mbit)
    output wire SPI_CLK,
    output wire SPI_CS_N,
    input  wire SPI_DIN,   // Spartan-6 T10 DIN/MISO
    output wire SPI_DOUT,  // Spartan-6 P10 MOSI

    // EEPROM (24LC04, I2C)
    inout  wire SDA,
    output wire SCL,

    // Micro SD Card Slot (SPI Mode)
    output wire SD_NCS,
    output wire SD_DIN,
    output wire SD_CLK,
    input  wire SD_DOUT,

    // RTC (DS1302)
    output wire RTC_SCLK,
    output wire RTC_nRST,
    inout  wire RTC_DATA,

    // SDRAM (HY57V2562GTR, 256 Mbit / 16M x 16-bit)
    output wire S_CLK,
    output wire S_CKE,
    output wire S_NCS,
    output wire S_NWE,
    output wire S_NCAS,
    output wire S_NRAS,
    output wire S_DQM0,
    output wire S_DQM1,
    output wire S_BA0,
    output wire S_BA1,
    output wire S_A0,
    output wire S_A1,
    output wire S_A2,
    output wire S_A3,
    output wire S_A4,
    output wire S_A5,
    output wire S_A6,
    output wire S_A7,
    output wire S_A8,
    output wire S_A9,
    output wire S_A10,
    output wire S_A11,
    output wire S_A12,
    inout  wire S_DB0,
    inout  wire S_DB1,
    inout  wire S_DB2,
    inout  wire S_DB3,
    inout  wire S_DB4,
    inout  wire S_DB5,
    inout  wire S_DB6,
    inout  wire S_DB7,
    inout  wire S_DB8,
    inout  wire S_DB9,
    inout  wire S_DB10,
    inout  wire S_DB11,
    inout  wire S_DB12,
    inout  wire S_DB13,
    inout  wire S_DB14,
    inout  wire S_DB15,

    // VGA Output (RGB565: 5-bit Red, 6-bit Green, 5-bit Blue + H/V Sync)
    output wire VGA_D0,   // BLUE0
    output wire VGA_D1,   // BLUE1
    output wire VGA_D2,   // BLUE2
    output wire VGA_D3,   // BLUE3
    output wire VGA_D4,   // BLUE4
    output wire VGA_D5,   // GREEN0
    output wire VGA_D6,   // GREEN1
    output wire VGA_D7,   // GREEN2
    output wire VGA_D8,   // GREEN3
    output wire VGA_D9,   // GREEN4
    output wire VGA_D10,  // GREEN5
    output wire VGA_D11,  // RED0
    output wire VGA_D12,  // RED1
    output wire VGA_D13,  // RED2
    output wire VGA_D14,  // RED3
    output wire VGA_D15,  // RED4
    output wire VGA_HS,   // Horizontal sync
    output wire VGA_VS,   // Vertical sync

    // CMOS Camera Port (J5, 9x2 Header)
    output wire CMOS_SCLK,
    inout  wire CMOS_SDAT,
    input  wire CMOS_VSYNC,
    input  wire CMOS_HREF,
    input  wire CMOS_PCLK,
    output wire CMOS_XCLK,
    input  wire CMOS_D7,
    input  wire CMOS_D6,
    input  wire CMOS_D5,
    input  wire CMOS_D4,
    input  wire CMOS_D3,
    input  wire CMOS_D2,
    input  wire CMOS_D1,
    input  wire CMOS_D0,
    output wire CMOS_RESET,
    output wire CMOS_PWDN,

    // GPIO Expansion Header J2 (40-Pin; Pins 1,37,38=GND, 2=VCC5V, 39,40=D3V3)
    inout wire J2_IO3,
    inout wire J2_IO4,
    inout wire J2_IO5,
    inout wire J2_IO6,
    inout wire J2_IO7,
    inout wire J2_IO8,
    inout wire J2_IO9,
    inout wire J2_IO10,
    inout wire J2_IO11,
    inout wire J2_IO12,
    inout wire J2_IO13,
    inout wire J2_IO14,
    inout wire J2_IO15,
    inout wire J2_IO16,
    inout wire J2_IO17,
    inout wire J2_IO18,
    inout wire J2_IO19,
    inout wire J2_IO20,
    inout wire J2_IO21,
    inout wire J2_IO22,
    inout wire J2_IO23,
    inout wire J2_IO24,
    inout wire J2_IO25,
    inout wire J2_IO26,
    inout wire J2_IO27,
    inout wire J2_IO28,
    inout wire J2_IO29,
    inout wire J2_IO30,
    inout wire J2_IO31,
    inout wire J2_IO32,
    inout wire J2_IO33,
    inout wire J2_IO34,
    inout wire J2_IO35,
    inout wire J2_IO36,

    // GPIO Expansion Header J3 (40-Pin; Pins 1,37,38=GND, 2=VCC5V, 39,40=D3V3)
    inout wire J3_IO3,
    inout wire J3_IO4,
    inout wire J3_IO5,
    inout wire J3_IO6,
    inout wire J3_IO7,
    inout wire J3_IO8,
    inout wire J3_IO9,
    inout wire J3_IO10,
    inout wire J3_IO11,
    inout wire J3_IO12,
    inout wire J3_IO13,
    inout wire J3_IO14,
    inout wire J3_IO15,
    inout wire J3_IO16,
    inout wire J3_IO17,
    inout wire J3_IO18,
    inout wire J3_IO19,
    inout wire J3_IO20,
    inout wire J3_IO21,
    inout wire J3_IO22,
    inout wire J3_IO23,
    inout wire J3_IO24,
    inout wire J3_IO25,
    inout wire J3_IO26,
    inout wire J3_IO27,
    inout wire J3_IO28,
    inout wire J3_IO29,
    inout wire J3_IO30,
    inout wire J3_IO31,
    inout wire J3_IO32,
    inout wire J3_IO33,
    inout wire J3_IO34,
    inout wire J3_IO35,
    inout wire J3_IO36
);

  // Instantiate your DUT here:
  basic u_dut (
      .i(KEY1),
      .o(LED0)
  );

endmodule

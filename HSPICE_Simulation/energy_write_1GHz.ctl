***************************************************
* REGISTER FILE WRITE ENERGY (VDD = 1.2)
* Measurement: en_deliv_write
***************************************************

.LIB ".../cadence_setup/freepdk45.l" tt_lib
.INCLUDE "RF_pl.ckt"		* register file netlist
.VEC "1GHz_write.vec"     * write-energy vector (wr_en=1)
.OPTION REDEFSUB

***************************************************
* GLOBAL PARAMETERS
***************************************************
.PARAM VDD = 1.2
.PARAM VSS = 0

.OPTION PARHIER=GLOBAL
.GLOBAL vdd! vss!

***************************************************
* SUPPLIES
***************************************************
Vdd vdd! 0 DC=VDD
Vss vss! 0 DC=VSS

***************************************************
* TRANSIENT SIMULATION
***************************************************
.TRAN 1ps 10ns

***************************************************
* ENERGY MEASUREMENTS
* Average over 5 full 1ns clock periods (2ns ? 7ns)
***************************************************
.MEASURE TRAN energy_total \
    INTEG('-VDD * I(Vdd)') FROM=2ns TO=7ns

.MEASURE TRAN en_deliv_write \
    PARAM='energy_total / 5'

.MEASURE TRAN frequency \
    PARAM='1 / 1n'

.END

***************************************************
* REGISTER FILE READ ENERGY (VDD = 1.2)
* Measurement: en_deliv_read
***************************************************

.LIB ".../cadence_setup/freepdk45.l" tt_lib
.INCLUDE "RF_pl.ckt"          * register file netlist
.VEC "1GHz_read.vec"     * vector file for read-energy test (1 ns clock)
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
* vec uses 1 ns clock; simulate long enough for = 7 ns
***************************************************
.TRAN 1ps 10ns

***************************************************
* ENERGY MEASUREMENTS
***************************************************

.MEASURE TRAN energy_total \
    INTEG('-VDD * I(Vdd)') FROM=2ns TO=7ns

.MEASURE TRAN en_deliv_read \
    PARAM='energy_total / 5'

.MEASURE TRAN frequency \
    PARAM='1 / 1n'

.END


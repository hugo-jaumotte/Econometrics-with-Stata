use http://fmwww.bc.edu/ec-p/data/wooldridge/card.dta, clear
egen moy = rowmean(fatheduc motheduc)
gen high_peduc = (moy >= 12)

tabstat wage IQ educ exper moy libcrd14, stat(mean sd min max)

histogram wage, density
histogram IQ, density

pwcorr wage IQ educ exper moy libcrd14

twoway scatter wage IQ
twoway (scatter wage IQ) (lfit wage IQ)

reg wage IQ, robust
estimates store m1

reg wage IQ moy, robust
estimates store m2

reg wage IQ moy exper, robust
estimates store m3

reg wage IQ moy exper educ, robust
estimates store m4

estimates table m1 m2 m3 m4, b se stats(N r2)

reg IQ libcrd14 moy exper educ
ivregress 2sls wage (IQ = libcrd14) moy exper educ, robust

reg wage c.IQ##i.high_peduc moy exper educ, robust
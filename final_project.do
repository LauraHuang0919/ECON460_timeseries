freduse RSAHORUSQ156S
rename RSAHORUSQ156S hos
tsmktim time, start(1980q1)
tsset time

tsline hos, title("Homeownership Rate")
graph rename p1
ac hos, title("Homeownership Rate")
graph rename p2
gen dhos = d.hos
dfuller hos, lags(4) regress
dfuller dhos, lags(4) regress
tsline dhos, title("Changes of Homeownership Rate")
graph rename p3
ac dhos, title("Changes of Homeownership Rate")
graph rename p4
tsappend, add(4)

arima dhos,  arima(0,0,0)
estimates store tmodel00
arima dhos,  arima(0,0,1)
estimates store tmodel01
arima dhos,  arima(0,0,2)
estimates store tmodel02
arima dhos,  arima(0,0,3)
estimates store tmodel03
arima dhos,  arima(0,0,4)
estimates store tmodel04
arima dhos,  arima(1,0,0)
estimates store tmodel10
arima dhos,  arima(1,0,1)
estimates store tmodel11
arima dhos,  arima(1,0,2)
estimates store tmodel12
arima dhos,  arima(1,0,3)
estimates store tmodel13
arima dhos,  arima(1,0,4)
estimates store tmodel14
arima dhos,  arima(2,0,0)
estimates store tmodel20
arima dhos,  arima(2,0,1)
estimates store tmodel21
arima dhos,  arima(2,0,2)
estimates store tmodel22
arima dhos,  arima(2,0,3)
estimates store tmodel23
arima dhos,  arima(2,0,4)
estimates store tmodel24
arima dhos,  arima(3,0,0)
estimates store tmodel30
arima dhos,  arima(3,0,1)
estimates store tmodel31
arima dhos,  arima(3,0,2)
estimates store tmodel32
arima dhos,  arima(3,0,3)
estimates store tmodel33
arima dhos,  arima(3,0,4)
estimates store tmodel34
arima dhos,  arima(4,0,0)
estimates store tmodel40
arima dhos,  arima(4,0,1)
estimates store tmodel41
arima dhos,  arima(4,0,2)
estimates store tmodel42
arima dhos,  arima(4,0,3)
estimates store tmodel43
arima dhos,  arima(4,0,4)
estimates store tmodel44
estimates stats tmodel00 tmodel01 tmodel02 tmodel03 tmodel04 tmodel10 tmodel11 tmodel12 tmodel13 tmodel14 tmodel20 tmodel21 tmodel22 tmodel23 tmodel24 tmodel30 tmodel31 tmodel32 tmodel33 tmodel34 tmodel40 tmodel41 tmodel42 tmodel43 tmodel44
arima dhos,  arima(2,0,2)
predict u, residuals, if time<=tq(2021q4)
reg dhos L(1/2).dhos L(1/2).u
testparm L(1/2).dhos L(1/2).u
tsline u, title("Residuals of Changes")
graph rename p5

gen y=dhos
reg y L(1/2).y L(1/2).u
predict y1
predict sf1,stdf
gen y1L=y1-1.645*sf1
gen y1U=y1+1.645*sf1
reg y L(2/3).y L(2/3).u
predict y2
predict sf2,stdf
gen y2L=y2-1.645*sf2
gen y2U=y2+1.645*sf2
reg y L(3/4).y L(3/4).u
predict y3
predict sf3,stdf
gen y3L=y3-1.645*sf3
gen y3U=y3+1.645*sf3
reg y L(4/5).y L(4/5).u
predict y4
predict sf4,stdf
gen y4L=y4-1.645*sf4
gen y4U=y4+1.645*sf4
egen p=rowfirst(y1 y2 y3 y4) if time>=tq(2022q1)
egen pL=rowfirst(y1L y2L y3L y4L) if time>=tq(2022q1)
egen pU=rowfirst(y1U y2U y3U y4U) if time>=tq(2022q1)
label variable p "forecast"
label variable pL "lower forecast interval"
label variable pU "upper forecast interval"
tsline y p pL pU if time>=tq(1980q2), title(Changes in Homeownership Rate) lpattern (solid longdash shortdash shortdash)
graph rename p6
tsline y p pL pU if time>=tq(2010q2), title(Changes in Homeownership Rate) lpattern (solid longdash shortdash shortdash)
graph rename p7
list time pL p pU if time>=tq(2022q1)

gen h1=y1+hos[168] if time<=tq(2022q1)
gen h2=h1[169]+y2 if time<=tq(2022q2)
gen h3=h2[170]+y3 if time<=tq(2022q3)
gen h4=h3[171]+y4 if time<=tq(2022q4)
gen h1L=y1L+hos[168] if time<=tq(2022q1)
gen h2L=h1L[169]+y2L if time<=tq(2022q2)
gen h3L=h2L[170]+y3L if time<=tq(2022q3)
gen h4L=h3L[171]+y4L if time<=tq(2022q4)
gen h1U=y1U+hos[168] if time<=tq(2022q1)
gen h2U=h1U[169]+y2U if time<=tq(2022q2)
gen h3U=h2U[170]+y3U if time<=tq(2022q3)
gen h4U=h3U[171]+y4U if time<=tq(2022q4)
egen hp=rowfirst(h1 h2 h3 h4) if time>=tq(2022q1)
egen hpL=rowfirst(h1L h2L h3L h4L) if time>=tq(2022q1)
egen hpU=rowfirst(h1U h2U h3U h4U) if time>=tq(2022q1)
label variable hp "forecast"
label variable hpL "lower forecast interval"
label variable hpU "upper forecast interval"
tsline hos hp hpL hpU if time>=tq(1980q1), title(Homeownership Rate) lpattern (solid longdash shortdash shortdash)
graph rename p8
tsline hos hp hpL hpU if time>=tq(2010q1), title(Homeownership Rate) lpattern (solid longdash shortdash shortdash)
graph rename p9

list time hpL hp hpU if time>=tq(2022q1)

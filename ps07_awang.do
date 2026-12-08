*
*
*   ECON2120: Econometrics
*   Problem Set 07
*   
*

clear all

cd "/Users/angiewang/Library/CloudStorage/OneDrive-Personal/Classes/fall2026/econ2120/wooldridge_data"

**** PROBLEM 2: alcohol.dta ****
use "alcohol.dta", clear

** 2a. OLS regression **
reg employ abuse age agesq educ educsq married famsize white northeast midwest south centcity outercity qrt1 qrt2 qrt3, robust


** 2c. First stage regression **
reg abuse mothalc fathalc age agesq educ educsq married famsize white northeast midwest south centcity outercity qrt1 qrt2 qrt3, robust

test mothalc fathalc


** 2e. 2SLS regression **
ivregress 2sls employ (abuse = mothalc fathalc) age agesq educ educsq married famsize white northeast midwest south centcity outercity qrt1 qrt2 qrt3, robust

** 2f. Overidentification test **
quietly ivregress 2sls employ (abuse = mothalc fathalc) age agesq educ educsq married famsize white northeast midwest south centcity outercity qrt1 qrt2 qrt3, robust
estat overid

* We fail to reject the null hypothesis that both instrumental variables are valid at the 5% significance level.

** 2g. Fitted value histogram **
quietly ivregress 2sls employ (abuse = mothalc fathalc) age agesq educ educsq married famsize white northeast midwest south centcity outercity qrt1 qrt2 qrt3, robust
predict employhat
histogram employhat

* It would not be appropriate to interpret these fitted values as probabilities of employment, as the OLS regression predicts values (probabilities of employment) greater than 1, which is impossible if interpreting the fitted values as probabilities. You can see this at the far right of the x axis. 


**** PROBLEM 3: GPA1.dta ****
use "GPA1.dta", clear

** 3a. OLS regression **
reg colGPA skipped, robust

** 3d. First stage regression **
reg skipped walk bike, robust

* The R-squared of the regression is 0.0682, which is lower than ideal but borderline acceptable. 

** 3e. 2SLS regression **
ivregress 2sls colGPA (skipped = walk bike), robust

** 3f. 2SLS with controls **
reg colGPA skipped hsGPA ACT age business engineer, robust

** 3g. First stage regression with controls **
reg skipped walk bike hsGPA ACT age business engineer, robust
testparm walk bike
predict skipped_hat

* Using a f test, we reject the null hypothesis that the coefficients on walk and bike equal zero. We cannot look at the R-squared to verify the relevance condition because this model includes other control variables that will increase the R-squared. 

** 3h. First stage regression with controls **
ivregress 2sls colGPA hsGPA ACT age business engineer (skipped = walk bike), robust

** 3i. Second stage regression with controls **
reg colGPA skipped_hat hsGPA ACT age business engineer, robust


**** PROBLEM 4: FISH.DTA ****
use "FISH.DTA", clear

** 4a. OLS regression **
reg ltotqty lavgprc, robust

* The OLS estimate of price elasticity of demand is -0.493, so a 1% increase in price is associated with an average 0.493% decrease in quantity demanded. The demand for fish is relatively inelastic.


** 4b. First stage regression **
reg lavgprc wave2 wave3 speed2 speed3, robust

** 4c. First stage regression with more controls **
reg lavgprc wave2 wave3 speed2 speed3 mon-thurs, robust
test wave2 wave3 speed2 speed3
test mon tues wed thurs

** 4e. 2SLS price elasticity of demand **
ivregress 2sls ltotqty (lavgprc = wave2 wave3 speed2 speed3), robust

** 4f. 2SLS price elasticity of supply **
ivregress 2sls ltotqty (lavgprc = mon-thurs), robust











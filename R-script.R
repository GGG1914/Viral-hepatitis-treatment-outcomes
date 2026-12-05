## chronic viral hepatitis treatment outcome analysis plan.
library(haven)
data <- read_sav("viral-hepatitis.sav")
library(survival)
colnames(data)
str(data)
relevant_columns <- c("Duration_of_folowup_Days", "LTFU",
                      "Hospital", "GENDER", "Enrollment_year_Binned",
                      "Age_at_enrollment", "Zoba_Recoded", "HBsAg_Binned",
                      "HIV_status", "HCV_baseline_viral_load",
                      "DAAT_Regimen_2_cats", "Baseline_FIB_score_binned",
                      "Baseline_AST", "Baseline_ALT")
dataset.relevant <- data[ , relevant_columns]
head(dataset.relevant)
data.cleaned <- na.omit(dataset.relevant)
head(data.cleaned)
str(data.cleaned)
View(data.cleaned)



data.cleaned$Hospital <- as.factor(data.cleaned$Hospital)

data.cleaned$GENDER <- as.factor(data.cleaned$GENDER)

data.cleaned$Enrollment_year_Binned <- as.factor(data.cleaned$Enrollment_year_Binned)

data.cleaned$Zoba_Recoded <- as.factor(data.cleaned$Zoba_Recoded)

data.cleaned$HBsAg_Binned <- as.factor(data.cleaned$HBsAg_Binned)

data.cleaned$HIV_status <- as.factor(data.cleaned$HIV_status)

data.cleaned$DAAT_Regimen_2_cats <- as.factor(data.cleaned$DAAT_Regimen_2_cats)

data.cleaned$Baseline_FIB_score_binned <- as.factor(data.cleaned$Baseline_FIB_score_binned)

data.cleaned$Baseline_FIB_score_binned <- relevel(data.cleaned$Baseline_FIB_score_binned, ref = "2")

data.cleaned$LTFU <- as.numeric(data.cleaned$LTFU)

data.cleaned$Duration_of_folowup_Days  <- as.numeric(data.cleaned$Duration_of_folowup_Days)

data.cleaned$Age_at_enrollment <- as.numeric(data.cleaned$Age_at_enrollment)

data.cleaned$HCV_baseline_viral_load   <- as.numeric(data.cleaned$HCV_baseline_viral_load)

data.cleaned$HCV_VL <- data.cleaned$HCV_baseline_viral_load / 1000000

data.cleaned$Baseline_AST <- as.numeric(data.cleaned$Baseline_AST)

data.cleaned$Baseline_ALT  <- as.numeric(data.cleaned$Baseline_ALT)



Survival.object <- Surv(data.cleaned$Duration_of_folowup_Days, data.cleaned$LTFU)
plot(survfit(Survival.object~1))

survfit(Survival.object ~ Hospital, data = data.cleaned)
survdiff(Survival.object ~ Hospital, data = data.cleaned)

survfit(Survival.object ~ GENDER, data = data.cleaned)
survdiff(Survival.object ~ GENDER, data = data.cleaned)

survfit(Survival.object ~ Enrollment_year_Binned, data = data.cleaned)
survdiff(Survival.object ~ Enrollment_year_Binned, data = data.cleaned)

survfit(Survival.object ~ Zoba_Recoded, data = data.cleaned)
survdiff(Survival.object ~ Zoba_Recoded, data = data.cleaned)

survfit(Survival.object ~ HBsAg_Binned, data = data.cleaned)
survdiff(Survival.object ~ HBsAg_Binned, data = data.cleaned)

survfit(Survival.object ~ HIV_status, data = data.cleaned)
survdiff(Survival.object ~ HIV_status, data = data.cleaned)

survfit(Survival.object ~ DAAT_Regimen_2_cats, data = data.cleaned)
survdiff(Survival.object ~ DAAT_Regimen_2_cats, data = data.cleaned)

survfit(Survival.object ~ Baseline_FIB_score_binned, data = data.cleaned)
survdiff(Survival.object ~ Baseline_FIB_score_binned, data = data.cleaned)


model.Hospital <- coxph(Survival.object ~ Hospital, data = data.cleaned)
summary(model.Hospital)

model.GENDER <- coxph(Survival.object ~ GENDER, data = data.cleaned)
summary(model.GENDER)

model.Enrollment_year_Binned <- coxph(Survival.object ~ Enrollment_year_Binned, 
                                      data = data.cleaned)
summary(model.Enrollment_year_Binned)

model.Age_at_enrollment <- coxph(Survival.object ~ Age_at_enrollment, 
                                 data = data.cleaned)
summary(model.Age_at_enrollment )

model.Zoba_Recoded <- coxph(Survival.object ~ Zoba_Recoded, data = data.cleaned)
summary(model.Zoba_Recoded)

model.HBsAg_Binned <- coxph(Survival.object ~ HBsAg_Binned, data = data.cleaned)
summary(model.HBsAg_Binned)

model.HIV_status <- coxph(Survival.object ~ HIV_status, data = data.cleaned)
summary(model.HIV_status)

model.HCV_VL <- coxph(Survival.object ~ HCV_VL, 
                                       data = data.cleaned)
summary(model.HCV_VL)

model.DAAT_Regimen_2_cats <- coxph(Survival.object ~ DAAT_Regimen_2_cats, 
                                   data = data.cleaned)
summary(model.DAAT_Regimen_2_cats)

model.Baseline_FIB_score_binned <- coxph(Survival.object ~ Baseline_FIB_score_binned, 
                                         data = data.cleaned)
summary(model.Baseline_FIB_score_binned)

model.Baseline_AST <- coxph(Survival.object ~ Baseline_AST, data = data.cleaned)
summary(model.Baseline_AST)

model.Baseline_ALT <- coxph(Survival.object ~ Baseline_ALT, data = data.cleaned)
summary(model.Baseline_ALT)


survival.model <- coxph(Survival.object ~ Hospital + GENDER + Enrollment_year_Binned +
                          Age_at_enrollment + Zoba_Recoded + HBsAg_Binned +
                          HIV_status + HCV_VL + DAAT_Regimen_2_cats +
                          Baseline_FIB_score_binned + Baseline_AST + Baseline_ALT,
                        data = data.cleaned)
summary(survival.model)

drop1(survival.model, test = "Chisq")
survival.model.1 <- update(survival.model, .~. - Zoba_Recoded)

drop1(survival.model.1, test = "Chisq")
survival.model.2 <- update(survival.model.1, . ~ . - GENDER)

drop1(survival.model.2, test = "Chisq")
survival.model.3 <- update(survival.model.2, . ~ . - HBsAg_Binned)
summary(survival.model.3)
drop1(survival.model.3, test = "Chisq")
Final.model <- survival.model.3

summary(Final.model)

Final.model.fit <- cox.zph(Final.model)

Final.model.fit

plot(Final.model.fit[1])
plot(Final.model.fit[2])
plot(Final.model.fit[3])
plot(Final.model.fit[4])
plot(Final.model.fit[5])
plot(Final.model.fit[6])
plot(Final.model.fit[7])
plot(Final.model.fit[8])
plot(Final.model.fit[9])
plot(Final.model.fit)

plot(survfit(Survival.object ~ Hospital, data = data.cleaned),
     col = c("blue", "red"), lwd = 2,
     xlab = "Days of follow-up", ylab = "Proportion retained in care",
     main = "Retention in care by hospital")
legend("bottomleft", legend = c("Orotta", "Halibet"),
       col = c("blue", "red"), lwd = 2, bty = "n")

plot(survfit(Survival.object ~ Enrollment_year_Binned, data = data.cleaned),
     col = c("blue", "red", "darkgreen"), lwd = 2,
     xlab = "Days of follow-up", ylab = "Proportion retained in care",
     main = "Retention in care by enrollment year")
legend("bottomleft", legend = c("2019 or earlier", "2020", "2021 or later"),
       col = c("blue", "red", "darkgreen"), lwd = 2, bty = "n")

plot(survfit(Survival.object ~ Baseline_FIB_score_binned, data = data.cleaned),
     col = c("blue", "red", "darkgreen"), lwd = 2,
     xlab = "Days of follow-up", ylab = "Proportion retained in care",
     main = "Retention in care by baseline FIB-4")
legend("bottomleft", legend = c("Cirrhosis likely", "Less likely", "Indeterminate"),
       col = c("blue", "red", "darkgreen"), lwd = 2, bty = "n")
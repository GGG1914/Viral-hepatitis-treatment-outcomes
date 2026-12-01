## chronic viral hepatitis treatment outcome analysis plan.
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

data.cleaned$Hospital                  <- as.factor(data.cleaned$Hospital)
data.cleaned$GENDER                    <- as.factor(data.cleaned$GENDER)
data.cleaned$Enrollment_year_Binned    <- as.factor(data.cleaned$Enrollment_year_Binned)
data.cleaned$Zoba_Recoded              <- as.factor(data.cleaned$Zoba_Recoded)
data.cleaned$HBsAg_Binned              <- as.factor(data.cleaned$HBsAg_Binned)
data.cleaned$HIV_status                <- as.factor(data.cleaned$HIV_status)
data.cleaned$DAAT_Regimen_2_cats       <- as.factor(data.cleaned$DAAT_Regimen_2_cats)
data.cleaned$Baseline_FIB_score_binned <- as.factor(data.cleaned$Baseline_FIB_score_binned)
data.cleaned$LTFU                      <- as.numeric(data.cleaned$LTFU)
data.cleaned$Duration_of_folowup_Days  <- as.numeric(data.cleaned$Duration_of_folowup_Days)
data.cleaned$Age_at_enrollment         <- as.numeric(data.cleaned$Age_at_enrollment)
data.cleaned$HCV_baseline_viral_load   <- as.numeric(data.cleaned$HCV_baseline_viral_load)
data.cleaned$Baseline_AST              <- as.numeric(data.cleaned$Baseline_AST)
data.cleaned$Baseline_ALT              <- as.numeric(data.cleaned$Baseline_ALT)

library(survival)
library(survminer)

Survival.object <- Surv(data.cleaned$Duration_of_folowup_Days, data.cleaned$LTFU)
plot(Survival.object)

model.GENDER <- coxph(Survival.object ~ GENDER, data = data.cleaned)
summary(model.GENDER)

model.Enrollment_year_Binned <- coxph(Survival.object ~ Enrollment_year_Binned, data = data.cleaned)
summary(model.Enrollment_year_Binned)

model.Age_at_enrollment <- coxph(Survival.object ~ Age_at_enrollment, data = data.cleaned)
summary(model.Age_at_enrollment)

model.Zoba_Recoded <- coxph(Survival.object ~ Zoba_Recoded, data = data.cleaned)
summary(model.Zoba_Recoded)

model.HBsAg_Binned <- coxph(Survival.object ~ HBsAg_Binned, data = data.cleaned)
summary(model.HBsAg_Binned)

model.HIV_status <- coxph(Survival.object ~ HIV_status, data = data.cleaned)
summary(model.HIV_status)

model.HCV_baseline_viral_load <- coxph(Survival.object ~ HCV_baseline_viral_load, data = data.cleaned)
summary(model.HCV_baseline_viral_load)

model.DAAT_Regimen_2_cats <- coxph(Survival.object ~ DAAT_Regimen_2_cats, data = data.cleaned)
summary(model.DAAT_Regimen_2_cats)

model.Baseline_FIB_score_binned <- coxph(Survival.object ~ Baseline_FIB_score_binned, data = data.cleaned)
summary(model.Baseline_FIB_score_binned)

model.Baseline_AST <- coxph(Survival.object ~ Baseline_AST, data = data.cleaned)
summary(model.Baseline_AST)

model.Baseline_ALT <- coxph(Survival.object ~ Baseline_ALT, data = data.cleaned)
summary(model.Baseline_ALT)

survival.model <- coxph(Survival.object ~ Hospital + GENDER + Enrollment_year_Binned +
                          Age_at_enrollment + Zoba_Recoded + HBsAg_Binned +
                          HIV_status + HCV_baseline_viral_load + DAAT_Regimen_2_cats +
                          Baseline_FIB_score_binned + Baseline_AST + Baseline_ALT,
                        data = data.cleaned)
summary(survival.model)
confint(survival.model)
drop1(survival.model, test = "Chisq")
model.step1 <- update(survival.model, . ~ . - Zoba_Recoded)
summary(model.step1)

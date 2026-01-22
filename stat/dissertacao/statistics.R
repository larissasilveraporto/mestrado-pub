#!/usr/bin/Rscript

# Load publication-ready plotting library
# install.packages("ggplot2", repos="https://cloud.r-project.org")
# install.packages("ggpubr", repos="https://cloud.r-project.org")
# install.packages("tikzDevice", repos="https://cloud.r-project.org")
library(ggplot2)
library(ggpubr)
library(tikzDevice)

# Disable scientific notation (999 penalty)
options(scipen = 999)

data_mid <- read.csv("data_mid.csv")
data_mie <- read.csv("data_mie.csv")
data <- rbind(data_mid, data_mie) # TODO do it the other way around

# Estatística Descritiva
cat("============================ Estatística Descritiva ============================\n")

column_names <- c("valid_N", "mean", "median", "minimum", "maximum", "lower_quartile", "upper_quartile", "std_dev")
shapiro_wilk_column_names <- c("valid_N", "W", "p_value")
wilcoxon_column_names <- c("valid_N", "T", "p_value")
mann_whitney_column_names <- c("c2_valid_N", "c3_valid_N", "U", "p_value")
#boxplot_column_names <- c("DCF", "DPD", "DNC", "DC")
boxplot_column_names <- c("DPD", "DNC", "DC")

## Dados Antropométricos
dados_antropometricos_v1 <- c("idade_pac", "v1_Peso", "Altura", "v1_IMC", "v1_pas", "v1_pad", "v1_pam", "usomeiadias")
dados_antropometricos_v2 <- c("idade_pac", "v2_Peso", "Altura", "v2_IMC", "v2_pas", "v2_pad", "v2_pam", "usomeiadias")
dados_antropometricos_v1_v2 <- union(dados_antropometricos_v1, dados_antropometricos_v2)

# Non-normally distributed
# XXX what corrections were made?
# See 4.2.6 Avaliação da microcirculação
variaveis <- c("Vegf_c", "corrig_DCF_medfim", "corrig_d_papila_medfim", "corrig_d_novcap_medfim", "corrig_d_cap_medfim", "Escala_dor", "Volume_total", "Vol_perna", "Vol_coxa", "ISL", "Doppler_safena_interna_diâmetro_croça", "saf_int_diâm_coxa", "saf_int_diâm_perna", "safena_externa_diâm", "espessura_cutânea_coxa", "esp_cut_perna", "esp_subcutânea_coxa", "esp_subcut_perna", "VCSS_S_sem_meia", "Lymph_ICF_LL_escore_total", "ICF_Função_física", "ICF_Função_mental", "ICF_Atividades_gerais", "ICF_mobilidade", "ICF_Domínios_da_vida")
variaveis_v1 <- c("Vegf_c_V1", "corrig_V1_DCF_medfim", "corrig_V1_d_papila_medfim", "corrig_V1_d_novcap_medfim", "corrig_V1_d_cap_medfim", "v1_Escala_dor", "v1_Volume_total", "v1_Vol_perna", "v1_Vol_coxa", "v1_ISL", "v1_Doppler_safena_interna_diâmetro_croça", "v1_saf_int_diâm_coxa", "v1_saf_int_diâm_perna", "v1_safena_externa_diâm", "v1_espessura_cutânea_coxa", "v1_esp_cut_perna", "v1_esp_subcutânea_coxa", "v1_esp_subcut_perna", "v1_VCSS_S_sem_meia", "v1_Lymph_ICF_LL_escore_total", "v1_ICF_Função_física", "v1_ICF_Função_mental", "v1_ICF_Atividades_gerais", "v1_ICF_mobilidade", "v1_ICF_Domínios_da_vida")
variaveis_v2 <- c("Vegf_c_V2", "corrig_V2_DCF_medfim", "corrig_V2_d_papila_medfim", "corrig_V2_d_novcap_medfim", "corrig_V2_d_cap_medfim", "v2_Escala_dor", "v2_Volume_total", "v2_Vol_perna", "v2_Vol_coxa", "v2_ISL", "v2_Doppler_safena_interna_diâmetro_croça", "v2_saf_int_diâm_coxa", "v2_saf_int_diâm_perna", "v2_safena_externa_diâm", "v2_espessura_cutânea_coxa", "v2_esp_cut_perna", "v2_esp_subcutânea_coxa", "v2_esp_subcut_perna", "v2_VCSS_S_sem_meia", "v2_Lymph_ICF_LL_escore_total", "v2_ICF_Função_física", "v2_ICF_Função_mental", "v2_ICF_Atividades_gerais", "v2_ICF_mobilidade", "v2_ICF_Domínios_da_vida")
variaveis_v1_v2 <- union(variaveis_v1, variaveis_v2)

### C2 V1
c2_v1_mid <- subset(data_mid, grupo_ceapV1 == 2)
c2_v1_mie <- subset(data_mie, grupo_ceapV1 == 2)
c2_v1 <- rbind(c2_v1_mid, c2_v1_mie)

### C3 V1
c3_v1_mid <- subset(data_mid, grupo_ceapV1 == 3)
c3_v1_mie <- subset(data_mie, grupo_ceapV1 == 3)
c3_v1 <- rbind(c3_v1_mid, c3_v1_mie)

### C2+C3 V1
c2_c3_v1 <- rbind(c2_v1, c3_v1)

### C2 V2
# NB: For V2, the same c2_v1 groups were used
#c2_v2_mid <- subset(data_mid, grupo_ceapV2 == 2)
#c2_v2_mie <- subset(data_mie, grupo_ceapV2 == 2)
#c2_v2 <- rbind(c2_v2_mid, c2_v2_mie)
c2_v2_mid <- c2_v1_mid
c2_v2_mie <- c2_v1_mie
c2_v2 <- rbind(c2_v2_mid, c2_v2_mie)

### C3 V2
# NB: For V2, the same c3_v1 groups were used
#c3_v2_mid <- subset(data_mid, grupo_ceapV2 == 3)
#c3_v2_mie <- subset(data_mie, grupo_ceapV2 == 3)
#c3_v2 <- rbind(c3_v2_mid, c3_v2_mie)
c3_v2_mid <- c3_v1_mid
c3_v2_mie <- c3_v1_mie
c3_v2 <- rbind(c3_v2_mid, c3_v2_mie)

### C2+C3 V2
c2_c3_v2 <- rbind(c2_v2, c3_v2)

# Patients were classified by CEAP group per member,
# a third grouping -- pat -- was created to calculate
# statistics common to the patient, e.g., anthropometric data
c2_v1_pat <- subset(c2_v1, !duplicated(cod_pac))
c3_v1_pat <- subset(c3_v1, !duplicated(cod_pac))
c2_v2_pat <- subset(c2_v2, !duplicated(cod_pac))
c3_v2_pat <- subset(c3_v2, !duplicated(cod_pac))

# Determine if variables are normally distributed
# Use the Shapiro-Wilk test to determine normality
cat("------------------------------- Shapiro-Wilk Test ------------------------------\n")
for (dado_antropometrico in dados_antropometricos_v1_v2) {
	assign(paste0("data_", dado_antropometrico), as.vector(data_mid[[dado_antropometrico]])) # Take only one side
	assign(paste0("ant_shapiro_wilk_valid_N_", dado_antropometrico),
	       length(get(paste0("data_", dado_antropometrico))[!is.na(get(paste0("data_", dado_antropometrico)))]))
	assign(paste0("ant_shapiro_wilk_", dado_antropometrico),
	       shapiro.test(get(paste0("data_", dado_antropometrico))))
}

for (var in variaveis_v1_v2) {
	assign(paste0("data_", var), as.vector(data[[var]]))
	assign(paste0("var_shapiro_wilk_valid_N_", var),
	       length(get(paste0("data_", var))[!is.na(get(paste0("data_", var)))]))
	assign(paste0("var_shapiro_wilk_", var),
	       shapiro.test(get(paste0("data_", var))))
}

for (column in shapiro_wilk_column_names) {
	assign(paste0("ant_shapiro_wilk_", column, "_all"), c())
	assign(paste0("var_shapiro_wilk_", column, "_all"), c())
}

for (dado_antropometrico in dados_antropometricos_v1_v2) {
	ant_shapiro_wilk_valid_N_all = c(ant_shapiro_wilk_valid_N_all, get(paste0("ant_shapiro_wilk_valid_N_", dado_antropometrico)))
	ant_shapiro_wilk_W_all = c(ant_shapiro_wilk_W_all, get(paste0("ant_shapiro_wilk_", dado_antropometrico))$statistic)
	ant_shapiro_wilk_p_value_all = c(ant_shapiro_wilk_p_value_all, get(paste0("ant_shapiro_wilk_", dado_antropometrico))$p.value)
}

for (var in variaveis_v1_v2) {
	var_shapiro_wilk_valid_N_all = c(var_shapiro_wilk_valid_N_all, get(paste0("var_shapiro_wilk_valid_N_", var)))
	var_shapiro_wilk_W_all = c(var_shapiro_wilk_W_all, get(paste0("var_shapiro_wilk_", var))$statistic)
	var_shapiro_wilk_p_value_all = c(var_shapiro_wilk_p_value_all, get(paste0("var_shapiro_wilk_", var))$p.value)
}

ant_shapiro_wilk_table <- data.frame(
	valid_N=ant_shapiro_wilk_valid_N_all,
	W=ant_shapiro_wilk_W_all,
	p_value=ant_shapiro_wilk_p_value_all,
	row.names=dados_antropometricos_v1_v2
)

var_shapiro_wilk_table <- data.frame(
	valid_N=var_shapiro_wilk_valid_N_all,
	W=var_shapiro_wilk_W_all,
	p_value=var_shapiro_wilk_p_value_all,
	row.names=variaveis_v1_v2
)

print(ant_shapiro_wilk_table)
write.csv(ant_shapiro_wilk_table, "ant_shapiro_wilk_table.csv")

print(var_shapiro_wilk_table)
write.csv(var_shapiro_wilk_table, "var_shapiro_wilk_table.csv")

# Plot
for (dado_antropometrico in dados_antropometricos_v1_v2) {
	plot <- ggqqplot(get(paste0("data_", dado_antropometrico)), ylab=dado_antropometrico, xlab="Distribuição Teórica")
	pdf(paste0("fig/ant_shapiro_wilk_", dado_antropometrico, ".pdf"), family="NimbusRom")
	print(plot)
	dev.off()
	svg(paste0("fig/ant_shapiro_wilk_", dado_antropometrico, ".svg"), family="NimbusRom")
	print(plot)
	dev.off()
}

for (var in variaveis_v1_v2) {
	plot <- ggqqplot(get(paste0("data_", var)), ylab=var, xlab="Distribuição Teórica")
	pdf(paste0("fig/var_shapiro_wilk_", var, ".pdf"), family="NimbusRom")
	print(plot)
	dev.off()
	svg(paste0("fig/var_shapiro_wilk_", var, ".svg"), family="NimbusRom")
	print(plot)
	dev.off()
}

# XXX ignore ggplot warnings
#summary(warnings())

# C2 V1
cat("------------------------------------- C2 V1 ------------------------------------\n")
for (dado_antropometrico in dados_antropometricos_v1) {
	assign(paste0("c2_", dado_antropometrico), as.vector(c2_v1_pat[[dado_antropometrico]]))
	assign(paste0("c2_valid_N_", dado_antropometrico),
	       length(get(paste0("c2_", dado_antropometrico))[!is.na(get(paste0("c2_", dado_antropometrico)))]))
	assign(paste0("c2_mean_", dado_antropometrico), mean(get(paste0("c2_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c2_median_", dado_antropometrico), median(get(paste0("c2_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c2_minimum_", dado_antropometrico), min(get(paste0("c2_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c2_maximum_", dado_antropometrico), max(get(paste0("c2_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c2_lower_quartile_", dado_antropometrico), quantile(get(paste0("c2_", dado_antropometrico)), probs=0.25, na.rm=TRUE))
	assign(paste0("c2_upper_quartile_", dado_antropometrico), quantile(get(paste0("c2_", dado_antropometrico)), probs=0.75, na.rm=TRUE))
	assign(paste0("c2_std_dev_", dado_antropometrico), sd(get(paste0("c2_", dado_antropometrico)), na.rm=TRUE))
	# Student's t-Test
	assign(paste0("c2_t_test_", dado_antropometrico), t.test(get(paste0("c2_", dado_antropometrico))))
	assign(paste0("c2_t_value_", dado_antropometrico), get(paste0("c2_t_test_", dado_antropometrico))$statistic)
	assign(paste0("c2_df_", dado_antropometrico), get(paste0("c2_t_test_", dado_antropometrico))$parameter)
	assign(paste0("c2_p_value_", dado_antropometrico), get(paste0("c2_t_test_", dado_antropometrico))$p.value)
}

for (var in variaveis_v1) {
	assign(paste0("c2_", var), as.vector(c2_v1[[var]]))
	assign(paste0("c2_valid_N_", var),
	       length(get(paste0("c2_", var))[!is.na(get(paste0("c2_", var)))]))
	assign(paste0("c2_mean_", var), mean(get(paste0("c2_", var)), na.rm=TRUE))
	assign(paste0("c2_median_", var), median(get(paste0("c2_", var)), na.rm=TRUE))
	assign(paste0("c2_minimum_", var), min(get(paste0("c2_", var)), na.rm=TRUE))
	assign(paste0("c2_maximum_", var), max(get(paste0("c2_", var)), na.rm=TRUE))
	assign(paste0("c2_lower_quartile_", var), quantile(get(paste0("c2_", var)), probs=0.25, na.rm=TRUE))
	assign(paste0("c2_upper_quartile_", var), quantile(get(paste0("c2_", var)), probs=0.75, na.rm=TRUE))
	assign(paste0("c2_std_dev_", var), sd(get(paste0("c2_", var)), na.rm=TRUE))
}

for (column in column_names) {
	assign(paste0("c2_ant_", column, "_all"), c())
	assign(paste0("c2_", column, "_all"), c())
}

for (dado_antropometrico in dados_antropometricos_v1) {
	c2_ant_valid_N_all = c(c2_ant_valid_N_all, get(paste0("c2_valid_N_", dado_antropometrico)))
	c2_ant_mean_all = c(c2_ant_mean_all, get(paste0("c2_mean_", dado_antropometrico)))
	c2_ant_median_all = c(c2_ant_median_all, get(paste0("c2_median_", dado_antropometrico)))
	c2_ant_minimum_all = c(c2_ant_minimum_all, get(paste0("c2_minimum_", dado_antropometrico)))
	c2_ant_maximum_all = c(c2_ant_maximum_all, get(paste0("c2_maximum_", dado_antropometrico)))
	c2_ant_lower_quartile_all = c(c2_ant_lower_quartile_all, get(paste0("c2_lower_quartile_", dado_antropometrico)))
	c2_ant_upper_quartile_all = c(c2_ant_upper_quartile_all, get(paste0("c2_upper_quartile_", dado_antropometrico)))
	c2_ant_std_dev_all = c(c2_ant_std_dev_all, get(paste0("c2_std_dev_", dado_antropometrico)))
}

c2_variaveis_antropometricas_v1_table <- data.frame(
	valid_N=c2_ant_valid_N_all,
	mean=c2_ant_mean_all,
	median=c2_ant_median_all,
	minimum=c2_ant_minimum_all,
	maximum=c2_ant_maximum_all,
	lower_quartile=c2_ant_lower_quartile_all,
	upper_quartile=c2_ant_upper_quartile_all,
	std_dev=c2_ant_std_dev_all,
	row.names=dados_antropometricos_v1
)

cat("_____________________________ Dados Antropométricos ____________________________\n")
print(c2_variaveis_antropometricas_v1_table)
write.csv(c2_variaveis_antropometricas_v1_table, "c2_variaveis_antropometricas_v1_table.csv")

for (var in variaveis_v1) {
	c2_valid_N_all = c(c2_valid_N_all, get(paste0("c2_valid_N_", var)))
	c2_mean_all = c(c2_mean_all, get(paste0("c2_mean_", var)))
	c2_median_all = c(c2_median_all, get(paste0("c2_median_", var)))
	c2_minimum_all = c(c2_minimum_all, get(paste0("c2_minimum_", var)))
	c2_maximum_all = c(c2_maximum_all, get(paste0("c2_maximum_", var)))
	c2_lower_quartile_all = c(c2_lower_quartile_all, get(paste0("c2_lower_quartile_", var)))
	c2_upper_quartile_all = c(c2_upper_quartile_all, get(paste0("c2_upper_quartile_", var)))
	c2_std_dev_all = c(c2_std_dev_all, get(paste0("c2_std_dev_", var)))
}

c2_variaveis_v1_table <- data.frame(
	valid_N=c2_valid_N_all,
	mean=c2_mean_all,
	median=c2_median_all,
	minimum=c2_minimum_all,
	maximum=c2_maximum_all,
	lower_quartile=c2_lower_quartile_all,
	upper_quartile=c2_upper_quartile_all,
	std_dev=c2_std_dev_all,
	row.names=variaveis_v1
)

cat("___________________________________ Variáveis __________________________________\n")
print(c2_variaveis_v1_table)
write.csv(c2_variaveis_v1_table, "c2_variaveis_v1_table.csv")

# C3 V1
cat("------------------------------------- C3 V1 ------------------------------------\n")
for (dado_antropometrico in dados_antropometricos_v1) {
	assign(paste0("c3_", dado_antropometrico), as.vector(c3_v1_pat[[dado_antropometrico]]))
	assign(paste0("c3_valid_N_", dado_antropometrico),
	       length(get(paste0("c3_", dado_antropometrico))[!is.na(get(paste0("c3_", dado_antropometrico)))]))
	assign(paste0("c3_mean_", dado_antropometrico), mean(get(paste0("c3_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c3_median_", dado_antropometrico), median(get(paste0("c3_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c3_minimum_", dado_antropometrico), min(get(paste0("c3_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c3_maximum_", dado_antropometrico), max(get(paste0("c3_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c3_lower_quartile_", dado_antropometrico), quantile(get(paste0("c3_", dado_antropometrico)), probs=0.25, na.rm=TRUE))
	assign(paste0("c3_upper_quartile_", dado_antropometrico), quantile(get(paste0("c3_", dado_antropometrico)), probs=0.75, na.rm=TRUE))
	assign(paste0("c3_std_dev_", dado_antropometrico), sd(get(paste0("c3_", dado_antropometrico)), na.rm=TRUE))
	# Student's t-Test
	assign(paste0("c3_t_test_", dado_antropometrico), t.test(get(paste0("c3_", dado_antropometrico))))
	assign(paste0("c3_t_value_", dado_antropometrico), get(paste0("c3_t_test_", dado_antropometrico))$statistic)
	assign(paste0("c3_df_", dado_antropometrico), get(paste0("c3_t_test_", dado_antropometrico))$parameter)
	assign(paste0("c3_p_value_", dado_antropometrico), get(paste0("c3_t_test_", dado_antropometrico))$p.value)
}

for (var in variaveis_v1) {
	assign(paste0("c3_", var), as.vector(c3_v1[[var]]))
	assign(paste0("c3_valid_N_", var),
	       length(get(paste0("c3_", var))[!is.na(get(paste0("c3_", var)))]))
	assign(paste0("c3_mean_", var), mean(get(paste0("c3_", var)), na.rm=TRUE))
	assign(paste0("c3_median_", var), median(get(paste0("c3_", var)), na.rm=TRUE))
	assign(paste0("c3_minimum_", var), min(get(paste0("c3_", var)), na.rm=TRUE))
	assign(paste0("c3_maximum_", var), max(get(paste0("c3_", var)), na.rm=TRUE))
	assign(paste0("c3_lower_quartile_", var), quantile(get(paste0("c3_", var)), probs=0.25, na.rm=TRUE))
	assign(paste0("c3_upper_quartile_", var), quantile(get(paste0("c3_", var)), probs=0.75, na.rm=TRUE))
	assign(paste0("c3_std_dev_", var), sd(get(paste0("c3_", var)), na.rm=TRUE))
}

for (column in column_names) {
	assign(paste0("c3_ant_", column, "_all"), c())
	assign(paste0("c3_", column, "_all"), c())
}

for (dado_antropometrico in dados_antropometricos_v1) {
	c3_ant_valid_N_all = c(c3_ant_valid_N_all, get(paste0("c3_valid_N_", dado_antropometrico)))
	c3_ant_mean_all = c(c3_ant_mean_all, get(paste0("c3_mean_", dado_antropometrico)))
	c3_ant_median_all = c(c3_ant_median_all, get(paste0("c3_median_", dado_antropometrico)))
	c3_ant_minimum_all = c(c3_ant_minimum_all, get(paste0("c3_minimum_", dado_antropometrico)))
	c3_ant_maximum_all = c(c3_ant_maximum_all, get(paste0("c3_maximum_", dado_antropometrico)))
	c3_ant_lower_quartile_all = c(c3_ant_lower_quartile_all, get(paste0("c3_lower_quartile_", dado_antropometrico)))
	c3_ant_upper_quartile_all = c(c3_ant_upper_quartile_all, get(paste0("c3_upper_quartile_", dado_antropometrico)))
	c3_ant_std_dev_all = c(c3_ant_std_dev_all, get(paste0("c3_std_dev_", dado_antropometrico)))
}

c3_variaveis_antropometricas_v1_table <- data.frame(
	valid_N=c3_ant_valid_N_all,
	mean=c3_ant_mean_all,
	median=c3_ant_median_all,
	minimum=c3_ant_minimum_all,
	maximum=c3_ant_maximum_all,
	lower_quartile=c3_ant_lower_quartile_all,
	upper_quartile=c3_ant_upper_quartile_all,
	std_dev=c3_ant_std_dev_all,
	row.names=dados_antropometricos_v1
)

cat("_____________________________ Dados Antropométricos ____________________________\n")
print(c3_variaveis_antropometricas_v1_table)
write.csv(c3_variaveis_antropometricas_v1_table, "c3_variaveis_antropometricas_v1_table.csv")

for (var in variaveis_v1) {
	c3_valid_N_all = c(c3_valid_N_all, get(paste0("c3_valid_N_", var)))
	c3_mean_all = c(c3_mean_all, get(paste0("c3_mean_", var)))
	c3_median_all = c(c3_median_all, get(paste0("c3_median_", var)))
	c3_minimum_all = c(c3_minimum_all, get(paste0("c3_minimum_", var)))
	c3_maximum_all = c(c3_maximum_all, get(paste0("c3_maximum_", var)))
	c3_lower_quartile_all = c(c3_lower_quartile_all, get(paste0("c3_lower_quartile_", var)))
	c3_upper_quartile_all = c(c3_upper_quartile_all, get(paste0("c3_upper_quartile_", var)))
	c3_std_dev_all = c(c3_std_dev_all, get(paste0("c3_std_dev_", var)))
}

c3_variaveis_v1_table <- data.frame(
	valid_N=c3_valid_N_all,
	mean=c3_mean_all,
	median=c3_median_all,
	minimum=c3_minimum_all,
	maximum=c3_maximum_all,
	lower_quartile=c3_lower_quartile_all,
	upper_quartile=c3_upper_quartile_all,
	std_dev=c3_std_dev_all,
	row.names=variaveis_v1
)

cat("___________________________________ Variáveis __________________________________\n")
print(c3_variaveis_v1_table)
write.csv(c3_variaveis_v1_table, "c3_variaveis_v1_table.csv")

# Variances
# C2xC3
cat("----------------------------------- C2xC3 V1 -----------------------------------\n")
for (dado_antropometrico in dados_antropometricos_v1) {
	v1_var <- var.test(get(paste0("c2_", dado_antropometrico)), get(paste0("c3_", dado_antropometrico)))
	F_ratio_variances <- v1_var$statistic
	p_value_variances <- v1_var$p.value
}

# C2 V2
cat("------------------------------------- C2 V2 ------------------------------------\n")
for (dado_antropometrico in dados_antropometricos_v2) {
	assign(paste0("c2_", dado_antropometrico), as.vector(c2_v2_pat[[dado_antropometrico]]))
	assign(paste0("c2_valid_N_", dado_antropometrico),
	       length(get(paste0("c2_", dado_antropometrico))[!is.na(get(paste0("c2_", dado_antropometrico)))]))
	assign(paste0("c2_mean_", dado_antropometrico), mean(get(paste0("c2_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c2_median_", dado_antropometrico), median(get(paste0("c2_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c2_minimum_", dado_antropometrico), min(get(paste0("c2_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c2_maximum_", dado_antropometrico), max(get(paste0("c2_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c2_lower_quartile_", dado_antropometrico), quantile(get(paste0("c2_", dado_antropometrico)), probs=0.25, na.rm=TRUE))
	assign(paste0("c2_upper_quartile_", dado_antropometrico), quantile(get(paste0("c2_", dado_antropometrico)), probs=0.75, na.rm=TRUE))
	assign(paste0("c2_std_dev_", dado_antropometrico), sd(get(paste0("c2_", dado_antropometrico)), na.rm=TRUE))
	# Student's t-Test
	assign(paste0("c2_t_test_", dado_antropometrico), t.test(get(paste0("c2_", dado_antropometrico))))
	assign(paste0("c2_t_value_", dado_antropometrico), get(paste0("c2_t_test_", dado_antropometrico))$statistic)
	assign(paste0("c2_df_", dado_antropometrico), get(paste0("c2_t_test_", dado_antropometrico))$parameter)
	assign(paste0("c2_p_value_", dado_antropometrico), get(paste0("c2_t_test_", dado_antropometrico))$p.value)
}

for (var in variaveis_v2) {
	assign(paste0("c2_", var), as.vector(c2_v2[[var]]))
	assign(paste0("c2_valid_N_", var),
	       length(get(paste0("c2_", var))[!is.na(get(paste0("c2_", var)))]))
	assign(paste0("c2_mean_", var), mean(get(paste0("c2_", var)), na.rm=TRUE))
	assign(paste0("c2_median_", var), median(get(paste0("c2_", var)), na.rm=TRUE))
	assign(paste0("c2_minimum_", var), min(get(paste0("c2_", var)), na.rm=TRUE))
	assign(paste0("c2_maximum_", var), max(get(paste0("c2_", var)), na.rm=TRUE))
	assign(paste0("c2_lower_quartile_", var), quantile(get(paste0("c2_", var)), probs=0.25, na.rm=TRUE))
	assign(paste0("c2_upper_quartile_", var), quantile(get(paste0("c2_", var)), probs=0.75, na.rm=TRUE))
	assign(paste0("c2_std_dev_", var), sd(get(paste0("c2_", var)), na.rm=TRUE))
}

for (column in column_names) {
	assign(paste0("c2_ant_", column, "_all"), c())
	assign(paste0("c2_", column, "_all"), c())
}

for (dado_antropometrico in dados_antropometricos_v2) {
	c2_ant_valid_N_all = c(c2_ant_valid_N_all, get(paste0("c2_valid_N_", dado_antropometrico)))
	c2_ant_mean_all = c(c2_ant_mean_all, get(paste0("c2_mean_", dado_antropometrico)))
	c2_ant_median_all = c(c2_ant_median_all, get(paste0("c2_median_", dado_antropometrico)))
	c2_ant_minimum_all = c(c2_ant_minimum_all, get(paste0("c2_minimum_", dado_antropometrico)))
	c2_ant_maximum_all = c(c2_ant_maximum_all, get(paste0("c2_maximum_", dado_antropometrico)))
	c2_ant_lower_quartile_all = c(c2_ant_lower_quartile_all, get(paste0("c2_lower_quartile_", dado_antropometrico)))
	c2_ant_upper_quartile_all = c(c2_ant_upper_quartile_all, get(paste0("c2_upper_quartile_", dado_antropometrico)))
	c2_ant_std_dev_all = c(c2_ant_std_dev_all, get(paste0("c2_std_dev_", dado_antropometrico)))
}

c2_variaveis_antropometricas_v2_table <- data.frame(
	valid_N=c2_ant_valid_N_all,
	mean=c2_ant_mean_all,
	median=c2_ant_median_all,
	minimum=c2_ant_minimum_all,
	maximum=c2_ant_maximum_all,
	lower_quartile=c2_ant_lower_quartile_all,
	upper_quartile=c2_ant_upper_quartile_all,
	std_dev=c2_ant_std_dev_all,
	row.names=dados_antropometricos_v2
)

cat("_____________________________ Dados Antropométricos ____________________________\n")
print(c2_variaveis_antropometricas_v2_table)
write.csv(c2_variaveis_antropometricas_v2_table, "c2_variaveis_antropometricas_v2_table.csv")

for (var in variaveis_v2) {
	c2_valid_N_all = c(c2_valid_N_all, get(paste0("c2_valid_N_", var)))
	c2_mean_all = c(c2_mean_all, get(paste0("c2_mean_", var)))
	c2_median_all = c(c2_median_all, get(paste0("c2_median_", var)))
	c2_minimum_all = c(c2_minimum_all, get(paste0("c2_minimum_", var)))
	c2_maximum_all = c(c2_maximum_all, get(paste0("c2_maximum_", var)))
	c2_lower_quartile_all = c(c2_lower_quartile_all, get(paste0("c2_lower_quartile_", var)))
	c2_upper_quartile_all = c(c2_upper_quartile_all, get(paste0("c2_upper_quartile_", var)))
	c2_std_dev_all = c(c2_std_dev_all, get(paste0("c2_std_dev_", var)))
}

c2_variaveis_v2_table <- data.frame(
	valid_N=c2_valid_N_all,
	mean=c2_mean_all,
	median=c2_median_all,
	minimum=c2_minimum_all,
	maximum=c2_maximum_all,
	lower_quartile=c2_lower_quartile_all,
	upper_quartile=c2_upper_quartile_all,
	std_dev=c2_std_dev_all,
	row.names=variaveis_v2
)

cat("___________________________________ Variáveis __________________________________\n")
print(c2_variaveis_v2_table)
write.csv(c2_variaveis_v2_table, "c2_variaveis_v2_table.csv")

# C3 V2
cat("------------------------------------- C3 V2 ------------------------------------\n")
for (dado_antropometrico in dados_antropometricos_v2) {
	assign(paste0("c3_", dado_antropometrico), as.vector(c3_v2_pat[[dado_antropometrico]]))
	assign(paste0("c3_valid_N_", dado_antropometrico),
	       length(get(paste0("c3_", dado_antropometrico))[!is.na(get(paste0("c3_", dado_antropometrico)))]))
	assign(paste0("c3_mean_", dado_antropometrico), mean(get(paste0("c3_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c3_median_", dado_antropometrico), median(get(paste0("c3_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c3_minimum_", dado_antropometrico), min(get(paste0("c3_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c3_maximum_", dado_antropometrico), max(get(paste0("c3_", dado_antropometrico)), na.rm=TRUE))
	assign(paste0("c3_lower_quartile_", dado_antropometrico), quantile(get(paste0("c3_", dado_antropometrico)), probs=0.25, na.rm=TRUE))
	assign(paste0("c3_upper_quartile_", dado_antropometrico), quantile(get(paste0("c3_", dado_antropometrico)), probs=0.75, na.rm=TRUE))
	assign(paste0("c3_std_dev_", dado_antropometrico), sd(get(paste0("c3_", dado_antropometrico)), na.rm=TRUE))
	# Student's t-Test
	assign(paste0("c3_t_test_", dado_antropometrico), t.test(get(paste0("c3_", dado_antropometrico))))
	assign(paste0("c3_t_value_", dado_antropometrico), get(paste0("c3_t_test_", dado_antropometrico))$statistic)
	assign(paste0("c3_df_", dado_antropometrico), get(paste0("c3_t_test_", dado_antropometrico))$parameter)
	assign(paste0("c3_p_value_", dado_antropometrico), get(paste0("c3_t_test_", dado_antropometrico))$p.value)
}

for (var in variaveis_v2) {
	assign(paste0("c3_", var), as.vector(c3_v2[[var]]))
	assign(paste0("c3_valid_N_", var),
	       length(get(paste0("c3_", var))[!is.na(get(paste0("c3_", var)))]))
	assign(paste0("c3_mean_", var), mean(get(paste0("c3_", var)), na.rm=TRUE))
	assign(paste0("c3_median_", var), median(get(paste0("c3_", var)), na.rm=TRUE))
	assign(paste0("c3_minimum_", var), min(get(paste0("c3_", var)), na.rm=TRUE))
	assign(paste0("c3_maximum_", var), max(get(paste0("c3_", var)), na.rm=TRUE))
	assign(paste0("c3_lower_quartile_", var), quantile(get(paste0("c3_", var)), probs=0.25, na.rm=TRUE))
	assign(paste0("c3_upper_quartile_", var), quantile(get(paste0("c3_", var)), probs=0.75, na.rm=TRUE))
	assign(paste0("c3_std_dev_", var), sd(get(paste0("c3_", var)), na.rm=TRUE))
}

for (column in column_names) {
	assign(paste0("c3_ant_", column, "_all"), c())
	assign(paste0("c3_", column, "_all"), c())
}

for (dado_antropometrico in dados_antropometricos_v2) {
	c3_ant_valid_N_all = c(c3_ant_valid_N_all, get(paste0("c3_valid_N_", dado_antropometrico)))
	c3_ant_mean_all = c(c3_ant_mean_all, get(paste0("c3_mean_", dado_antropometrico)))
	c3_ant_median_all = c(c3_ant_median_all, get(paste0("c3_median_", dado_antropometrico)))
	c3_ant_minimum_all = c(c3_ant_minimum_all, get(paste0("c3_minimum_", dado_antropometrico)))
	c3_ant_maximum_all = c(c3_ant_maximum_all, get(paste0("c3_maximum_", dado_antropometrico)))
	c3_ant_lower_quartile_all = c(c3_ant_lower_quartile_all, get(paste0("c3_lower_quartile_", dado_antropometrico)))
	c3_ant_upper_quartile_all = c(c3_ant_upper_quartile_all, get(paste0("c3_upper_quartile_", dado_antropometrico)))
	c3_ant_std_dev_all = c(c3_ant_std_dev_all, get(paste0("c3_std_dev_", dado_antropometrico)))
}

c3_variaveis_antropometricas_v2_table <- data.frame(
	valid_N=c3_ant_valid_N_all,
	mean=c3_ant_mean_all,
	median=c3_ant_median_all,
	minimum=c3_ant_minimum_all,
	maximum=c3_ant_maximum_all,
	lower_quartile=c3_ant_lower_quartile_all,
	upper_quartile=c3_ant_upper_quartile_all,
	std_dev=c3_ant_std_dev_all,
	row.names=dados_antropometricos_v2
)

cat("_____________________________ Dados Antropométricos ____________________________\n")
print(c3_variaveis_antropometricas_v2_table)
write.csv(c3_variaveis_antropometricas_v2_table, "c3_variaveis_antropometricas_v2_table.csv")

for (var in variaveis_v2) {
	c3_valid_N_all = c(c3_valid_N_all, get(paste0("c3_valid_N_", var)))
	c3_mean_all = c(c3_mean_all, get(paste0("c3_mean_", var)))
	c3_median_all = c(c3_median_all, get(paste0("c3_median_", var)))
	c3_minimum_all = c(c3_minimum_all, get(paste0("c3_minimum_", var)))
	c3_maximum_all = c(c3_maximum_all, get(paste0("c3_maximum_", var)))
	c3_lower_quartile_all = c(c3_lower_quartile_all, get(paste0("c3_lower_quartile_", var)))
	c3_upper_quartile_all = c(c3_upper_quartile_all, get(paste0("c3_upper_quartile_", var)))
	c3_std_dev_all = c(c3_std_dev_all, get(paste0("c3_std_dev_", var)))
}

c3_variaveis_v2_table <- data.frame(
	valid_N=c3_valid_N_all,
	mean=c3_mean_all,
	median=c3_median_all,
	minimum=c3_minimum_all,
	maximum=c3_maximum_all,
	lower_quartile=c3_lower_quartile_all,
	upper_quartile=c3_upper_quartile_all,
	std_dev=c3_std_dev_all,
	row.names=variaveis_v2
)

cat("___________________________________ Variáveis __________________________________\n")
print(c3_variaveis_v2_table)
write.csv(c3_variaveis_v2_table, "c3_variaveis_v2_table.csv")

cat("------------------------------- Teste de Wilcoxon ------------------------------\n")
# C2 V1xV2
cat("___________________________________ C2 V1xV2 ___________________________________\n")
for (i in 1:length(variaveis)) {
	assign(paste0("c2_v1xv2_wilcoxon_", variaveis[i]),
	       wilcox.test(get(paste0("c2_", variaveis_v1[i])), get(paste0("c2_", variaveis_v2[i])), paired=TRUE, exact=FALSE))
}

for (column in wilcoxon_column_names) {
	assign(paste0("c2_v1xv2_wilcoxon_", column, "_all"), c())
}

for (i in 1:length(variaveis)) {
	c2_v1xv2_wilcoxon_valid_N_all = c(c2_v1xv2_wilcoxon_valid_N_all,
	       min(get(paste0("c2_valid_N_", variaveis_v1[i])), get(paste0("c2_valid_N_", variaveis_v2[i]))))
	c2_v1xv2_wilcoxon_T_all = c(c2_v1xv2_wilcoxon_T_all, get(paste0("c2_v1xv2_wilcoxon_", variaveis[i]))$statistic)
	c2_v1xv2_wilcoxon_p_value_all = c(c2_v1xv2_wilcoxon_p_value_all, get(paste0("c2_v1xv2_wilcoxon_", variaveis[i]))$p.value)
}

c2_v1xv2_wilcoxon_table <- data.frame(
	valid_N=c2_v1xv2_wilcoxon_valid_N_all,
	T=c2_v1xv2_wilcoxon_T_all,
	p_value=c2_v1xv2_wilcoxon_p_value_all,
	row.names=variaveis
)

print(c2_v1xv2_wilcoxon_table)
write.csv(c2_v1xv2_wilcoxon_table, "c2_v1xv2_wilcoxon_table.csv")

# C3 V1xV2
cat("___________________________________ C3 V1xV2 ___________________________________\n")
for (i in 1:length(variaveis)) {
	assign(paste0("c3_v1xv2_wilcoxon_", variaveis[i]),
	       wilcox.test(get(paste0("c3_", variaveis_v1[i])), get(paste0("c3_", variaveis_v2[i])), paired=TRUE, exact=FALSE))
}

for (column in wilcoxon_column_names) {
	assign(paste0("c3_v1xv2_wilcoxon_", column, "_all"), c())
}

for (i in 1:length(variaveis)) {
	c3_v1xv2_wilcoxon_valid_N_all = c(c3_v1xv2_wilcoxon_valid_N_all,
	       min(get(paste0("c3_valid_N_", variaveis_v1[i])), get(paste0("c3_valid_N_", variaveis_v2[i]))))
	c3_v1xv2_wilcoxon_T_all = c(c3_v1xv2_wilcoxon_T_all, get(paste0("c3_v1xv2_wilcoxon_", variaveis[i]))$statistic)
	c3_v1xv2_wilcoxon_p_value_all = c(c3_v1xv2_wilcoxon_p_value_all, get(paste0("c3_v1xv2_wilcoxon_", variaveis[i]))$p.value)
}

c3_v1xv2_wilcoxon_table <- data.frame(
	valid_N=c3_v1xv2_wilcoxon_valid_N_all,
	T=c3_v1xv2_wilcoxon_T_all,
	p_value=c3_v1xv2_wilcoxon_p_value_all,
	row.names=variaveis
)

print(c3_v1xv2_wilcoxon_table)
write.csv(c3_v1xv2_wilcoxon_table, "c3_v1xv2_wilcoxon_table.csv")

cat("----------------------------- Teste de Mann-Whitney ----------------------------\n")
# V1 C2xC3
cat("___________________________________ V1 C2xC3 ___________________________________\n")
for (i in 1:length(variaveis)) {
	assign(paste0("v1_c2xc3_mann_whitney_", variaveis[i]),
	       wilcox.test(get(paste0("c2_", variaveis_v1[i])), get(paste0("c3_", variaveis_v1[i])), paired=FALSE, exact=FALSE))
}

for (column in mann_whitney_column_names) {
	assign(paste0("v1_c2xc3_mann_whitney_", column, "_all"), c())
}

for (i in 1:length(variaveis)) {
	v1_c2xc3_mann_whitney_c2_valid_N_all = c(v1_c2xc3_mann_whitney_c2_valid_N_all,
	       get(paste0("c2_valid_N_", variaveis_v1[i])))
	v1_c2xc3_mann_whitney_c3_valid_N_all = c(v1_c2xc3_mann_whitney_c3_valid_N_all,
	       get(paste0("c3_valid_N_", variaveis_v1[i])))
	v1_c2xc3_mann_whitney_U_all = c(v1_c2xc3_mann_whitney_U_all, get(paste0("v1_c2xc3_mann_whitney_", variaveis[i]))$statistic)
	v1_c2xc3_mann_whitney_p_value_all = c(v1_c2xc3_mann_whitney_p_value_all, get(paste0("v1_c2xc3_mann_whitney_", variaveis[i]))$p.value)
}

v1_c2xc3_mann_whitney_table <- data.frame(
	c2_valid_N=v1_c2xc3_mann_whitney_c2_valid_N_all,
	c3_valid_N=v1_c2xc3_mann_whitney_c3_valid_N_all,
	U=v1_c2xc3_mann_whitney_U_all,
	p_value=v1_c2xc3_mann_whitney_p_value_all,
	row.names=variaveis
)

print(v1_c2xc3_mann_whitney_table)
write.csv(v1_c2xc3_mann_whitney_table, "v1_c2xc3_mann_whitney_table.csv")

# V2 C2xC3
cat("___________________________________ V2 C2xC3 ___________________________________\n")
for (i in 1:length(variaveis)) {
	assign(paste0("v2_c2xc3_mann_whitney_", variaveis[i]),
	       wilcox.test(get(paste0("c2_", variaveis_v2[i])), get(paste0("c3_", variaveis_v2[i])), paired=FALSE, exact=FALSE))
}

for (column in mann_whitney_column_names) {
	assign(paste0("v2_c2xc3_mann_whitney_", column, "_all"), c())
}

for (i in 1:length(variaveis)) {
	v2_c2xc3_mann_whitney_c2_valid_N_all = c(v2_c2xc3_mann_whitney_c2_valid_N_all,
	       get(paste0("c2_valid_N_", variaveis_v2[i])))
	v2_c2xc3_mann_whitney_c3_valid_N_all = c(v2_c2xc3_mann_whitney_c3_valid_N_all,
	       get(paste0("c3_valid_N_", variaveis_v2[i])))
	v2_c2xc3_mann_whitney_U_all = c(v2_c2xc3_mann_whitney_U_all, get(paste0("v2_c2xc3_mann_whitney_", variaveis[i]))$statistic)
	v2_c2xc3_mann_whitney_p_value_all = c(v2_c2xc3_mann_whitney_p_value_all, get(paste0("v2_c2xc3_mann_whitney_", variaveis[i]))$p.value)
}

v2_c2xc3_mann_whitney_table <- data.frame(
	c2_valid_N=v2_c2xc3_mann_whitney_c2_valid_N_all,
	c3_valid_N=v2_c2xc3_mann_whitney_c3_valid_N_all,
	U=v2_c2xc3_mann_whitney_U_all,
	p_value=v2_c2xc3_mann_whitney_p_value_all,
	row.names=variaveis
)

print(v2_c2xc3_mann_whitney_table)
write.csv(v2_c2xc3_mann_whitney_table, "v2_c2xc3_mann_whitney_table.csv")

cat("----------------------------- Correlação de Spearman ---------------------------\n")
# V1 C2+C3
cat("___________________________________ V1 C2+C3 ___________________________________\n")
for (var in variaveis_v1) {
	assign(paste0("c2_c3_spearman_", var), as.vector(c2_c3_v1[[var]]))
}

for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		assign(paste0("c2_c3_spearman_", variaveis_v1[i], "_", variaveis_v1[j]),
		       cor.test(get(paste0("c2_c3_spearman_", variaveis_v1[i])), get(paste0("c2_c3_spearman_", variaveis_v1[j])), method="spearman"))
	}
}

# XXX ignore spearman warnings
#summary(warnings())

v1_c2_c3_spearman_table <- matrix(ncol=length(variaveis), nrow=length(variaveis))
for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		var <- paste0("c2_c3_spearman_", variaveis_v1[i], "_", variaveis_v1[j])
		v1_c2_c3_spearman_table[i, j] <- if (!is.na(get(var)$estimate) & i != j & get(var)$p.value < 0.05) { paste0(get(var)$estimate, "*") } else { get(var)$estimate }
	}
}
v1_c2_c3_spearman_table <- data.frame(v1_c2_c3_spearman_table, row.names=variaveis_v1)
colnames(v1_c2_c3_spearman_table) <- variaveis_v1
# print(v1_c2_c3_spearman_table)
write.csv(v1_c2_c3_spearman_table, "v1_c2_c3_spearman_table.csv")

# V1 C2
cat("_____________________________________ V1 C2 ____________________________________\n")
for (var in variaveis_v1) {
	assign(paste0("c2_spearman_", var), as.vector(c2_v1[[var]]))
}

for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		assign(paste0("c2_spearman_", variaveis_v1[i], "_", variaveis_v1[j]),
		       cor.test(get(paste0("c2_spearman_", variaveis_v1[i])), get(paste0("c2_spearman_", variaveis_v1[j])), method="spearman"))
	}
}

# XXX ignore spearman warnings
#summary(warnings())

v1_c2_spearman_table <- matrix(ncol=length(variaveis), nrow=length(variaveis))
for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		var <- paste0("c2_spearman_", variaveis_v1[i], "_", variaveis_v1[j])
		v1_c2_spearman_table[i, j] <- if (!is.na(get(var)$estimate) & i != j & get(var)$p.value < 0.05) { paste0(get(var)$estimate, "*") } else { get(var)$estimate }
	}
}
v1_c2_spearman_table <- data.frame(v1_c2_spearman_table, row.names=variaveis_v1)
colnames(v1_c2_spearman_table) <- variaveis_v1
# print(v1_c2_spearman_table)
write.csv(v1_c2_spearman_table, "v1_c2_spearman_table.csv")

# V1 C3
cat("_____________________________________ V1 C3 ____________________________________\n")
for (var in variaveis_v1) {
	assign(paste0("c3_spearman_", var), as.vector(c3_v1[[var]]))
}

for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		assign(paste0("c3_spearman_", variaveis_v1[i], "_", variaveis_v1[j]),
		       cor.test(get(paste0("c3_spearman_", variaveis_v1[i])), get(paste0("c3_spearman_", variaveis_v1[j])), method="spearman"))
	}
}

# XXX ignore spearman warnings
#summary(warnings())

v1_c3_spearman_table <- matrix(ncol=length(variaveis), nrow=length(variaveis))
for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		var <- paste0("c3_spearman_", variaveis_v1[i], "_", variaveis_v1[j])
		v1_c3_spearman_table[i, j] <- if (!is.na(get(var)$estimate) & i != j & get(var)$p.value < 0.05) { paste0(get(var)$estimate, "*") } else { get(var)$estimate }
	}
}
v1_c3_spearman_table <- data.frame(v1_c3_spearman_table, row.names=variaveis_v1)
colnames(v1_c3_spearman_table) <- variaveis_v1
# print(v1_c3_spearman_table)
write.csv(v1_c3_spearman_table, "v1_c3_spearman_table.csv")

# V2 C2+C3
cat("___________________________________ V2 C2+C3 ___________________________________\n")
for (var in variaveis_v2) {
	assign(paste0("c2_c3_spearman_", var), as.vector(c2_c3_v2[[var]]))
}

for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		assign(paste0("c2_c3_spearman_", variaveis_v2[i], "_", variaveis_v2[j]),
		       cor.test(get(paste0("c2_c3_spearman_", variaveis_v2[i])), get(paste0("c2_c3_spearman_", variaveis_v2[j])), method="spearman"))
	}
}

# XXX ignore spearman warnings
#summary(warnings())

v2_c2_c3_spearman_table <- matrix(ncol=length(variaveis), nrow=length(variaveis))
for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		var <- paste0("c2_c3_spearman_", variaveis_v2[i], "_", variaveis_v2[j])
		v2_c2_c3_spearman_table[i, j] <- if (!is.na(get(var)$estimate) & i != j & get(var)$p.value < 0.05) { paste0(get(var)$estimate, "*") } else { get(var)$estimate }
	}
}
v2_c2_c3_spearman_table <- data.frame(v2_c2_c3_spearman_table, row.names=variaveis_v2)
colnames(v2_c2_c3_spearman_table) <- variaveis_v2
# print(v2_c2_c3_spearman_table)
write.csv(v2_c2_c3_spearman_table, "v2_c2_c3_spearman_table.csv")

# V2 C2
cat("_____________________________________ V2 C2 ____________________________________\n")
for (var in variaveis_v2) {
	assign(paste0("c2_spearman_", var), as.vector(c2_v2[[var]]))
}

for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		assign(paste0("c2_spearman_", variaveis_v2[i], "_", variaveis_v2[j]),
		       cor.test(get(paste0("c2_spearman_", variaveis_v2[i])), get(paste0("c2_spearman_", variaveis_v2[j])), method="spearman"))
	}
}

# XXX ignore spearman warnings
#summary(warnings())

v2_c2_spearman_table <- matrix(ncol=length(variaveis), nrow=length(variaveis))
for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		var <- paste0("c2_spearman_", variaveis_v2[i], "_", variaveis_v2[j])
		v2_c2_spearman_table[i, j] <- if (!is.na(get(var)$estimate) & i != j & get(var)$p.value < 0.05) { paste0(get(var)$estimate, "*") } else { get(var)$estimate }
	}
}
v2_c2_spearman_table <- data.frame(v2_c2_spearman_table, row.names=variaveis_v2)
colnames(v2_c2_spearman_table) <- variaveis_v2
# print(v2_c2_spearman_table)
write.csv(v2_c2_spearman_table, "v2_c2_spearman_table.csv")

# V2 C3
cat("_____________________________________ V2 C3 ____________________________________\n")
for (var in variaveis_v2) {
	assign(paste0("c3_spearman_", var), as.vector(c3_v2[[var]]))
}

for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		assign(paste0("c3_spearman_", variaveis_v2[i], "_", variaveis_v2[j]),
		       cor.test(get(paste0("c3_spearman_", variaveis_v2[i])), get(paste0("c3_spearman_", variaveis_v2[j])), method="spearman"))
	}
}

# XXX ignore spearman warnings
#summary(warnings())

v2_c3_spearman_table <- matrix(ncol=length(variaveis), nrow=length(variaveis))
for (i in 1:length(variaveis)) {
	for (j in 1:length(variaveis)) {
		var <- paste0("c3_spearman_", variaveis_v2[i], "_", variaveis_v2[j])
		v2_c3_spearman_table[i, j] <- if (!is.na(get(var)$estimate) & i != j & get(var)$p.value < 0.05) { paste0(get(var)$estimate, "*") } else { get(var)$estimate }
	}
}
v2_c3_spearman_table <- data.frame(v2_c3_spearman_table, row.names=variaveis_v2)
colnames(v2_c3_spearman_table) <- variaveis_v2
# print(v2_c3_spearman_table)
write.csv(v2_c3_spearman_table, "v2_c3_spearman_table.csv")

cat("------------------------------- Teste Qui Quadrado -----------------------------\n")
# Membros que mudaram de classificação (obs: não pacientes)
chisq_c2_c2 <- sum(c2_v1$grupo_ceapV2 == 2)
chisq_c2_c3 <- sum(c2_v1$grupo_ceapV2 == 3)
chisq_c2_tot <- chisq_c2_c2 + chisq_c2_c3

chisq_c3_c2 <- sum(c3_v1$grupo_ceapV2 == 2)
chisq_c3_c3 <- sum(c3_v1$grupo_ceapV2 == 3)
chisq_c3_tot <- chisq_c3_c2 + chisq_c3_c3

chisq_df <- matrix(nrow=3, ncol=3)
chisq_df[1,] <- c(chisq_c2_c2, chisq_c2_c3, chisq_c2_tot)
chisq_df[2,] <- c(chisq_c3_c2, chisq_c3_c3, chisq_c3_tot)
chisq_df[3,] <- c(chisq_c2_c2 + chisq_c3_c2, chisq_c2_c3 + chisq_c3_c3, chisq_c2_tot + chisq_c3_tot)
chisq_df <- data.frame(chisq_df, row.names=c("v1_c2", "v1_c3", "Total"))
colnames(chisq_df) <- c("v2_c2", "v2_c3", "Total")

cat("_______________________________ Contingency Tables _____________________________\n")
print(chisq_df)
write.csv(chisq_df, "chisq_contingency_tables.csv")

cat("____________________________________ χ² Tests __________________________________\n")
chisq_test <- chisq.test(chisq_df[1:2, 1:2])
chisq_tests_table <- matrix(nrow=2, ncol=3)
chisq_tests_table[1,] <- c(chisq_test$statistic, chisq_test$parameter, chisq_test$p.value)
chisq_tests_table[2,] <- c(chisq_c2_tot + chisq_c3_tot, NA, NA)
chisq_tests_table <- data.frame(chisq_tests_table, row.names=c("χ²", "N"))
colnames(chisq_tests_table) <- c("Value", "df", "p-value")
print(chisq_tests_table)
write.csv(chisq_tests_table, "chisq_tests.csv")

cat("____________________________________ Boxplots __________________________________\n")
DCF <- c(data$corrig_V1_DCF_medfim, data$corrig_V2_DCF_medfim)
DPD <- c(data$corrig_V1_d_papila_medfim, data$corrig_V2_d_papila_medfim)
DNC <- c(data$corrig_V1_d_novcap_medfim, data$corrig_V2_d_novcap_medfim)
DC <- c(data$corrig_V1_d_cap_medfim, data$corrig_V2_d_cap_medfim)
visita <- as.factor(c(rep(1, length(data$corrig_V1_DCF_medfim)), rep(2, length(data$corrig_V2_DCF_medfim))))
CEAP <- c(data$grupo_ceapV1, data$grupo_ceapV1) # Same V1 groups
dcf <- data.frame(DCF=DCF, DPD=DPD, DNC=DNC, DC=DC, Visita=visita, CEAP=CEAP)
#boxplot_ylabs <- c("cap/mm²", "µm", "µm", "µm")
boxplot_ylabs <- c("µm", "µm", "µm")
# BEGIN-XXX plot separately
	boxplot <- ggboxplot(dcf, "CEAP", "DCF", color="Visita", palette="grey", xlab="Grupo CEAP",
	       ylab=paste0("DCF", " (", "cap$/$mm\\textsuperscript{2}", ")"), na.rm=TRUE, legend="right", add="boxplot") +
	       annotate("text", x=1.3, y=83, label= "*") +
	       annotate("text", x=2.3, y=89, label= "*")
	tikz(paste0("fig/", "DCF", ".tex"), width=6, height=5, timestamp=FALSE)
	print(boxplot)
	dev.off()
	boxplot <- ggboxplot(dcf, "CEAP", "DCF", color="Visita", palette="grey", xlab="Grupo CEAP",
	       ylab=paste0("DCF", " (", "cap/mm²", ")"), na.rm=TRUE, legend="right", add="boxplot") +
	       annotate("text", x=1.3, y=83, label= "*") +
	       annotate("text", x=2.3, y=89, label= "*")
	pdf(paste0("fig/", "DCF", ".pdf"), family="NimbusRom")
	print(boxplot)
	dev.off()
	svg(paste0("fig/", "DCF", ".svg"), family="NimbusRom")
	print(boxplot)
	dev.off()
# END-XXX
for (i in 1:length(boxplot_column_names)) {
	col <- boxplot_column_names[i]
	boxplot <- ggboxplot(dcf, "CEAP", col, color="Visita", palette="grey", xlab="Grupo CEAP",
	       ylab=paste0(col, " (", boxplot_ylabs[i], ")"), na.rm=TRUE, legend="right", add="boxplot")
	tikz(paste0("fig/", col, ".tex"), width=6, height=5, timestamp=FALSE)
	print(boxplot)
	dev.off()
	pdf(paste0("fig/", col, ".pdf"), family="NimbusRom")
	print(boxplot)
	dev.off()
	svg(paste0("fig/", col, ".svg"), family="NimbusRom")
	print(boxplot)
	dev.off()
}
# BEGIN-XXX plot separately
	boxplot <- ggviolin(dcf, "CEAP", "DCF", color="Visita", palette="grey", xlab="Grupo CEAP",
	       ylab=paste0("DCF", " (", "cap$/$mm\\textsuperscript{2}", ")"), na.rm=TRUE, legend="right", add="boxplot") +
	       annotate("text", x=1.25, y=83, label= "*") +
	       annotate("text", x=2.25, y=89, label= "*")
	tikz(paste0("fig/violin_", "DCF", ".tex"), width=6, height=5, timestamp=FALSE)
	print(boxplot)
	dev.off()
	boxplot <- ggviolin(dcf, "CEAP", "DCF", color="Visita", palette="grey", xlab="Grupo CEAP",
	       ylab=paste0("DCF", " (", "cap/mm²", ")"), na.rm=TRUE, legend="right", add="boxplot") +
	       annotate("text", x=1.25, y=83, label= "*") +
	       annotate("text", x=2.25, y=89, label= "*")
	pdf(paste0("fig/violin_", "DCF", ".pdf"), family="NimbusRom")
	print(boxplot)
	dev.off()
	svg(paste0("fig/violin_", "DCF", ".svg"), family="NimbusRom")
	print(boxplot)
	dev.off()
# END-XXX
for (i in 1:length(boxplot_column_names)) {
	col <- boxplot_column_names[i]
	boxplot <- ggviolin(dcf, "CEAP", col, color="Visita", palette="grey", xlab="Grupo CEAP",
	       ylab=paste0(col, " (", boxplot_ylabs[i], ")"), na.rm=TRUE, legend="right", alpha=0.5, add="boxplot")
	tikz(paste0("fig/violin_", col, ".tex"), width=6, height=5, timestamp=FALSE)
	print(boxplot)
	dev.off()
	pdf(paste0("fig/violin_", col, ".pdf"), family="NimbusRom")
	print(boxplot)
	dev.off()
	svg(paste0("fig/violin_", col, ".svg"), family="NimbusRom")
	print(boxplot)
	dev.off()
}

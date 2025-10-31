data <- read.table("data/df_sim_2.txt", header = TRUE)

data_numbers <- data %>% select(conc, conc_jitter, signal_orig, signal_out)

#Mean of each Column
data_numbers %>% colMeans()


#Median of all Rows
data_numbers %>% colMedians()

#Interquartilsabstand (IQR)
data_numbers %>% sapply(IQR)

#Trimmed Mean by 10%
data_numbers %>% sapply(mean, trim=0.1)

#Winsorized Mean
data_numbers %>% sapply(Winsorize)

#Standard Derivation
data_numbers %>% sapply(sd)



library(readr)

#my_data_DNA_FISH <- read_tsv("MAX_Cmatruchotii_Eub338-Lx488_DNA_s04.czi - C=0.txt")

my_data_PNA_FISH <- read_tsv("Single Corynebacterium filament text image.txt")

# Change into a numerical matrix and Keep only values greater than or equal to 2000 

# my_data_DNA_FISH <- my_data_DNA_FISH[my_data_DNA_FISH >= 2000]

## not removing background:
# my_data_PNA_FISH <- my_data_PNA_FISH[my_data_PNA_FISH >= 0]

## removing background by substracting 2000:
my_data_PNA_FISH <- my_data_PNA_FISH[my_data_PNA_FISH >= 4000]

library(ggplot2)
library(ggbreak)

#row1 <- rep("DNA_FISH", length(my_data_DNA_FISH))
row2 <- rep("PNA_FISH", length(my_data_PNA_FISH))

#data_compile <- data.frame(group = c(row1, row2), value = c(my_data_DNA_FISH, my_data_PNA_FISH))

data_compile <- data.frame(group = c(row2), value = c(my_data_PNA_FISH))

# Using ggplot2 to create side-by-side plots and ggbreak to add y-axis breaks

ggplot(data_compile, aes(x = value, fill = group)) +
  geom_histogram(alpha = 0.5, position = "identity", bins = 50, color = "black") +
  scale_fill_manual(values = c("lightblue")) +
  labs(x = "Single-pixel Fluorescence Intensity (a.u.)", y = "Counts") + xlim (0, 50000) + ylim (0, 2000) + 
  theme(legend.position = "right") + 
  labs(title = expression(paste("Histogram of single-pixel fluorescence intensity on", italic("Corynebacterium matruchotii"))))

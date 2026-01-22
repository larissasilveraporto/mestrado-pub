# Rscript ./uerj-grafico.R

# install.packages("ggplot2", repos="https://cloud.r-project.org")
# install.packages("ggpubr", repos="https://cloud.r-project.org")
# install.packages("tikzDevice", repos="https://cloud.r-project.org")
library(ggplot2)
library(ggpubr)
library(tikzDevice)

years <- c(2007, 2008, 2009, 2010, 2011)
values <- c(100, 400, 450, 1100, 1900)
df <- data.frame(years, values)
# pdf("uerj-grafico.pdf", family="NimbusRom")
tikz("uerj-grafico.tex", width=6, height=5, timestamp=FALSE)
ggline(df, x="years", y="values", xlab="", ylab="", shape=18, point.size=3) + grids(axis="y", linetype="solid") + scale_y_continuous(expand = c(0,0)) + expand_limits(y = c(0,2500))
dev.off()

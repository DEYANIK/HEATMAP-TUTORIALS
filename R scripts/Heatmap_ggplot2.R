# Loading the libraries
library(readxl)
library(reshape2)
library(dplyr)

# the data (my mock-data)
df <- read_excel("C:/Users/USER/Desktop/Heatmap_tutorial/Heatmap_test_data.xlsx")
head(df)
# Set rownames from first column
rownames(df) <- df[[1]]

# creating another dataframe dx
dx <- df[, -1]

# Convert to matrix with proper rownames
df_final <- as.matrix(dx)
head(df_final)
# setting the rownames
rownames(df_final) <- df[[1]]
# looking at the df_final now
head(df_final)

# Notice, the gene names are now added

#reshaping and conversion to the long format for the ggplot
df_long <- melt(df_final)
# adding the column names
colnames(df_long) <- c("Genes", "Species", "Count")
#check once
head(df_long)
# now as the data is redy in th elong format, we will proceed to the making of the actual heatmaps.
plot_gg_aes <- ggplot(df_long, aes(x = Species, y = Genes, fill = Count)) +
  # making custom tiles and tile size along with white border
  geom_tile(color = "white", size = 1) +
  coord_fixed(ratio = 1)+
  scale_fill_gradientn(
    # getting own custom colors
    colours = c(
      "#5A8A5A", "#6A9A6A", "#7AAA7A", "#8ABA8A", "#9ACA9A", "#AADAAA", "#BAEABA", "#CAFACA"),
    # fixing custom scale ranges
    values = scales::rescale(c(0, 5, 15, 30, 60, 200, 400, 900)),
    name = "Counts"
  ) +
  labs(
    # adding title of the plot along with the axes names
    title = "Gene Count Heatmap",
    x = "Species",
    y = "Genes"
  ) +
  scale_x_discrete(expand = c(0, 0)) +
  scale_y_discrete(expand = c(0, 0)) +
  theme_minimal(base_size = 9) +
  theme(
    # customizing the scale texts along with the angles as the name is lengthy
    axis.text.x = element_text(angle = 45, hjust = 1,size = 12, face = "italic"),
    axis.text.y = element_text(size = 12, face = "bold"),
    legend.title = element_text( size = 10, face = "bold"),
    legend.text = element_text(size = 9),
    # setting the main title in between
    plot.title = element_text(hjust = 0.5, size = 10, face = "bold"),
  )
plot_gg_aes
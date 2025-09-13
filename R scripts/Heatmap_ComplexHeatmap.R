# making using ComplexHeatmap
library(readxl)    
library(ComplexHeatmap)  
library(circlize)     

# loading the input data
df <- read_excel("C:/Users/USER/Desktop/Heatmap_tutorial/Heatmap_test_data.xlsx")

# fixing the row and column names
rownames(df) <- df[[1]]
# defining another dataframe for the columns
dx <- df[, -1]
colnames(dx)
# defining final matrix with proper rownames and colnames
df_final <- as.matrix(dx)    
rownames(df_final) <- df[[1]]  # Explicitly set rownames again
# custom colors
my_colors <- colorRamp2(breaks = c(min(df_final), mean(df_final), max(df_final)), colors = c("#2166AC", "#E5D9B4", "#B10026"))
continous_colors <- ColorMapping(name = "Counts", col_fun = my_colors)
# calling ComplexHeatmap
plot_complex <- Heatmap(df_final, name = "Counts",
                        col = continous_colors,
                        cluster_rows = FALSE,
                        cluster_columns = FALSE,
                        border = TRUE,
                        border_gp = gpar(col = "black", lwd = 2.5),  
                        rect_gp = gpar(col = "black", lwd = 1.35),
                        row_names_gp = gpar(fontsize = 10),
                        column_title = "Gene Count Heatmap",
                        column_names_gp = gpar(fontsize = 10),
                        heatmap_legend_param = list(title = "Count-data", legend_height = unit(4, "cm")))
draw(plot_complex)
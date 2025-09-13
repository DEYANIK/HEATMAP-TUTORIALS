# making using pheatmap
library(readxl)    
library(pheatmap)  
library(dplyr)     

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
my_colours <- colorRampPalette(c(
  "#2166AC", "#4393C3", "#92C5DE", "#D1E5F0","#FFFFFF", "#FDBF6F", "#FF7F00", "#E31A1C", "#B10026"))(100)
# calling pheatmap
pheatmap(
  df_final,
  color = my_colours,
  border_color = "black",
  cluster_rows = FALSE,
  cluster_cols = FALSE,
  show_rownames = TRUE,   
  show_colnames = TRUE,
  annotation_row = NULL,  
  annotation_col = NULL,
  legend = TRUE,                  
  fontsize_row = 10,
  fontsize_col = 10,
  angle_col = 45,
  main = "Gene Count Heatmap"
)
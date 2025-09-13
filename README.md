Heatmap Tutorial in R
================
Anik Dey
August 2025

## About Heatmap:

Heatmaps are a common method of representing data due to its comparative
display and representation of a large amount of data. It provides a
comprehensive overview of all the data at a single glance.

In the context of Biology and Biological data, heatmaps remain a popular
approach to display data in an easy yet aesthetic fashion.

I am using a mock gene-count data for 19 genes across 15 organisms :
Heatmap_test_data.xlsx. If you want to try it out for yourself, it is
available on my Github.

## Hereby, I am gonna use and compare three libraries:

1.  **ggplot2** - Universal package for making good plots, heavily
    customizable.
2.  **pheatmap** - Simple and solid heatmap.
3.  **ComplexHeatmap** - as the name suggests, a bit complex but
    aesthetic

## Preparing the data -

``` r
# Loading the libraries
library(readxl)
```

    ## Warning: package 'readxl' was built under R version 4.2.3

``` r
library(reshape2)
```

    ## Warning: package 'reshape2' was built under R version 4.2.3

``` r
library(dplyr)
```

    ## Warning: package 'dplyr' was built under R version 4.2.3

    ## 
    ## Attaching package: 'dplyr'

    ## The following objects are masked from 'package:stats':
    ## 
    ##     filter, lag

    ## The following objects are masked from 'package:base':
    ## 
    ##     intersect, setdiff, setequal, union

``` r
# the data (my mock-data)
df <- read_excel("C:/Users/USER/Desktop/Heatmap_tutorial/Heatmap_test_data.xlsx")
head(df)
```

    ## # A tibble: 6 × 16
    ##   Genes  org_1 org_2 org_3 org_4 org_5 org_6 org_7 org_8 org_9 org_10 org_11
    ##   <chr>  <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>  <dbl>  <dbl>
    ## 1 gene_1   380   213     9   653   141   830    18   485   104     16    511
    ## 2 gene_2    19     1   312    14   222   472     4   814    12    312      4
    ## 3 gene_3   200   141   210   219   174    13   114    25   186    193    221
    ## 4 gene_4   512   567   783   103     5     5    36     2    10     10    788
    ## 5 gene_5     8    14     9    72    21    13   661   455   177    198     86
    ## 6 gene_6    90   258   723   886    61   296    41    11   461    512    472
    ## # ℹ 4 more variables: org_12 <dbl>, org_13 <dbl>, org_14 <dbl>, org_15 <dbl>

``` r
# Set rownames from first column
rownames(df) <- df[[1]]
```

    ## Warning: Setting row names on a tibble is deprecated.

``` r
# creating another dataframe dx
dx <- df[, -1]

# Convert to matrix with proper rownames
df_final <- as.matrix(dx)
head(df_final)
```

    ##      org_1 org_2 org_3 org_4 org_5 org_6 org_7 org_8 org_9 org_10 org_11 org_12
    ## [1,]   380   213     9   653   141   830    18   485   104     16    511    121
    ## [2,]    19     1   312    14   222   472     4   814    12    312      4      5
    ## [3,]   200   141   210   219   174    13   114    25   186    193    221    159
    ## [4,]   512   567   783   103     5     5    36     2    10     10    788    139
    ## [5,]     8    14     9    72    21    13   661   455   177    198     86     19
    ## [6,]    90   258   723   886    61   296    41    11   461    512    472    394
    ##      org_13 org_14 org_15
    ## [1,]    107    218    647
    ## [2,]      6    232     90
    ## [3,]    170    142     38
    ## [4,]      6    327    135
    ## [5,]    283     17    334
    ## [6,]    247    344      7

``` r
# setting the rownames
rownames(df_final) <- df[[1]]
# looking at the df_final now
head(df_final)
```

    ##        org_1 org_2 org_3 org_4 org_5 org_6 org_7 org_8 org_9 org_10 org_11
    ## gene_1   380   213     9   653   141   830    18   485   104     16    511
    ## gene_2    19     1   312    14   222   472     4   814    12    312      4
    ## gene_3   200   141   210   219   174    13   114    25   186    193    221
    ## gene_4   512   567   783   103     5     5    36     2    10     10    788
    ## gene_5     8    14     9    72    21    13   661   455   177    198     86
    ## gene_6    90   258   723   886    61   296    41    11   461    512    472
    ##        org_12 org_13 org_14 org_15
    ## gene_1    121    107    218    647
    ## gene_2      5      6    232     90
    ## gene_3    159    170    142     38
    ## gene_4    139      6    327    135
    ## gene_5     19    283     17    334
    ## gene_6    394    247    344      7

``` r
# Notice, the gene names are now added

#reshaping and conversion to the long format for the ggplot
df_long <- melt(df_final)
# adding the column names
colnames(df_long) <- c("Genes", "Species", "Count")
#check once
head(df_long)
```

    ##    Genes Species Count
    ## 1 gene_1   org_1   380
    ## 2 gene_2   org_1    19
    ## 3 gene_3   org_1   200
    ## 4 gene_4   org_1   512
    ## 5 gene_5   org_1     8
    ## 6 gene_6   org_1    90

``` r
# now as the data is redy in th elong format, we will proceed to the making of the actual heatmaps.
```

In the above steps I have prepred the data and converted them into long
form, which will make the construction of heatmap easier.

## Using ggplot2:

``` r
library(ggplot2)
plot_gg <- ggplot(df_long, aes(x = Species, y = Genes, fill = Count)) +
  geom_tile() +
  labs(x = "Species", y = "Genes", fill = "Counts") +
  theme_minimal()
plot_gg
```

![](README_files/figure-gfm/unnamed-chunk-2-1.png)<!-- -->

Fig1: The Default heatmap using ggplot2

Now, the current heatmap doesnot look very aesthetic and flattering. For
the heatmap to be more aesthetic, we need to add more parameters to the
plot. We can add our own color palette along with border color to make
the tiles more distinct. Moreover, we can also alter the tile
dimentions.

``` r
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
```

    ## Warning: Using `size` aesthetic for lines was deprecated in ggplot2 3.4.0.
    ## ℹ Please use `linewidth` instead.
    ## This warning is displayed once every 8 hours.
    ## Call `lifecycle::last_lifecycle_warnings()` to see where this warning was
    ## generated.

``` r
plot_gg_aes
```

![](README_files/figure-gfm/unnamed-chunk-3-1.png)<!-- --> Fig 2 :
Aesthetic heatmap made with ggplot2

Now, as we see the result that, we get a good-looking heatmap as
compared to the basic one seen earlier.

On comparison with the basic plot, we can see a more square like block
pattern due to the geom_tile and the border of tile is set to white,
this could be set to any custom color.

## Pheatmap

Moving on further with pheatmap:

``` r
# making using pheatmap
library(readxl)    
library(pheatmap)  
library(dplyr)     

# loading the input data
df <- read_excel("C:/Users/USER/Desktop/Heatmap_tutorial/Heatmap_test_data.xlsx")

# fixing the row and column names
rownames(df) <- df[[1]]
```

    ## Warning: Setting row names on a tibble is deprecated.

``` r
# defining another dataframe for the columns
dx <- df[, -1]
colnames(dx)
```

    ##  [1] "org_1"  "org_2"  "org_3"  "org_4"  "org_5"  "org_6"  "org_7"  "org_8" 
    ##  [9] "org_9"  "org_10" "org_11" "org_12" "org_13" "org_14" "org_15"

``` r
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
  legend = TRUE,                  
  fontsize_row = 10,
  fontsize_col = 10,
  main = "Gene Count Heatmap"
)
```

![](README_files/figure-gfm/unnamed-chunk-4-1.png)<!-- --> Fig 3:
Heatmap made with pheatmap

Here, we get a heatmap generated by pheatmap.

Notice, we used less amount of arguments, but the amount of utility
ggplot2 provides is way more and is more customisable.

## ComplexHeatmap

``` r
# making using ComplexHeatmap
library(readxl)    
library(ComplexHeatmap)  
```

    ## Loading required package: grid

    ## ========================================
    ## ComplexHeatmap version 2.14.0
    ## Bioconductor page: http://bioconductor.org/packages/ComplexHeatmap/
    ## Github page: https://github.com/jokergoo/ComplexHeatmap
    ## Documentation: http://jokergoo.github.io/ComplexHeatmap-reference
    ## 
    ## If you use it in published research, please cite either one:
    ## - Gu, Z. Complex Heatmap Visualization. iMeta 2022.
    ## - Gu, Z. Complex heatmaps reveal patterns and correlations in multidimensional 
    ##     genomic data. Bioinformatics 2016.
    ## 
    ## 
    ## The new InteractiveComplexHeatmap package can directly export static 
    ## complex heatmaps into an interactive Shiny app with zero effort. Have a try!
    ## 
    ## This message can be suppressed by:
    ##   suppressPackageStartupMessages(library(ComplexHeatmap))
    ## ========================================
    ## ! pheatmap() has been masked by ComplexHeatmap::pheatmap(). Most of the arguments
    ##    in the original pheatmap() are identically supported in the new function. You 
    ##    can still use the original function by explicitly calling pheatmap::pheatmap().

    ## 
    ## Attaching package: 'ComplexHeatmap'

    ## The following object is masked from 'package:pheatmap':
    ## 
    ##     pheatmap

``` r
library(circlize)     
```

    ## Warning: package 'circlize' was built under R version 4.2.3

    ## ========================================
    ## circlize version 0.4.16
    ## CRAN page: https://cran.r-project.org/package=circlize
    ## Github page: https://github.com/jokergoo/circlize
    ## Documentation: https://jokergoo.github.io/circlize_book/book/
    ## 
    ## If you use it in published research, please cite:
    ## Gu, Z. circlize implements and enhances circular visualization
    ##   in R. Bioinformatics 2014.
    ## 
    ## This message can be suppressed by:
    ##   suppressPackageStartupMessages(library(circlize))
    ## ========================================

``` r
# loading the input data
df <- read_excel("C:/Users/USER/Desktop/Heatmap_tutorial/Heatmap_test_data.xlsx")

# fixing the row and column names
rownames(df) <- df[[1]]
```

    ## Warning: Setting row names on a tibble is deprecated.

``` r
# defining another dataframe for the columns
dx <- df[, -1]
colnames(dx)
```

    ##  [1] "org_1"  "org_2"  "org_3"  "org_4"  "org_5"  "org_6"  "org_7"  "org_8" 
    ##  [9] "org_9"  "org_10" "org_11" "org_12" "org_13" "org_14" "org_15"

``` r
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
```

![](README_files/figure-gfm/unnamed-chunk-5-1.png)<!-- --> Fig 4:
Heatmap with ComplexHeatmap.

This library produces quite aesthetic heatmap, with customizable
features.

Some more resources to read forward and readmore about it in general:

<https://jokergoo.github.io/2020/05/06/translate-from-pheatmap-to-complexheatmap/>

<https://r-graph-gallery.com/79-levelplot-with-ggplot2.html>

<https://ggplot2.tidyverse.org/reference/index.html>

<https://cran.r-project.org/web/packages/pheatmap/>

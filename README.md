# Cochran vs Slovin

**A Bibliometric and Simulation-Based Comparison of Cochran and Slovin Sample Size Formulas**

Weksi Budiaji, Ferdian Bangkit Wijaya, Devina Umi Setianingtyas, Syaima Fahriyah

## Overview

Abstract

Determining an appropriate sample size is a critical stage in quantitative survey research. In Indonesia, Slovin's formula is widely used for its apparent simplicity, yet it is often applied without adequate understanding of its statistical assumptions. This article compares Slovin's and Cochran's formulas through bibliometric analysis and statistical simulation. Using a PRISMA-based search strategy in Scopus, 820 documents on Cochran's formula (published 1959–2025) and 350 documents on Slovin's formula (published 2015–2025) were analyzed. Geographically, Cochran-related literature is distributed across multiple countries, with Iran contributing the largest share (69.3%), whereas Slovin-related literature is highly concentrated in Indonesia (84.8%), with limited international collaboration. Simulation results show that Cochran's formula with finite population correction responds dynamically to changes in population proportion (p) and confidence level (1−α). At a 95% confidence level and a margin of error of 0.05, Cochran's formula yielded sample sizes of approximately 278 and 69 for p = 0.50 and p = 0.95, respectively, whereas Slovin's formula consistently produced approximately 286. These findings indicate that Cochran's formula is more appropriate for inferential research requiring explicit control over precision and confidence, whereas Slovin's formula should be used with caution.

---

## Files

- **biblio.R**: reproducile code in R
- **cochran.csv**: cochran data
- **slovin.csv**: slovin data

---

## Included Example 

The package includes several datasets for reproducing the examples in the documentation.

```r
library(bibliometrix)
datslovin <- convert2df("slovin.csv", dbsource = "scopus", format = "csv",
                  remove.duplicates = TRUE)
analslovin <- biblioAnalysis(datslovin, sep = ";")
plot(analslovin)
ringkasanslovin <- summary(analslovin)
jaringanslovin <- biblioNetwork(datslovin, analysis = "co-occurrences", 
                          network = "authors",
                          n = NULL, sep = ";", short = FALSE, 
                          shortlabel = TRUE, remove.terms = NULL,
                          synonyms = NULL)
net <- networkPlot(jaringanslovin, n = 30, type = "kamada", 
                   Title = "co-occurrences", labelsize = 1)
```


---

## Citation

If you use this article in published research, please cite

```
W Budiaji, FB Wijaya, DU Setianingtyas, S Fahriyah. 2026. A Bibliometric and Simulation-Based Comparison of Cochran and Slovin Sample Size Formulas. TJS: Theta Journal of Statistics Vol 2, No 2. doi: 10.62870/tjs.v2i2.40923
```

---

## License

Released under the GPL 3.0 license.

---

## Author

**Weksi Budiaji**

Email: budiaji@untirta.ac.id

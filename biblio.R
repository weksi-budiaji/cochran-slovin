# Warnings concerning the Slovin Formula Usage
# bibliometric comparison: cochran and slovin formula

slovin <- read.csv("slovin.csv")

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


# Jaringan Topik Penelitian: dari keyword
# Ranking 10 Urutan Pertama: author, tahun
# Perkembangan Publikasi: grafik
# Jaringan Pengarang: network
# Asal Negara Pengarang: bar chart
# Pengarang yang Paling Banyak Disitir: bar chart
# Analisis Institusi Berdasarkan Afiliasi Penulis: pie chart
# Klasifikasi Berdasarkan Subject area: engineering, mathematics, etc
# Klasifikasi Berdasarkan tipe dokumen: grafik 4 point x
# Klasifikasi Berdasarkan lembaga pendanaan: 
 
cochran <- read.csv("cochran.csv")

datcochran <- convert2df("cochran.csv", dbsource = "scopus", format = "csv",
                        remove.duplicates = TRUE)
analcochran <- biblioAnalysis(datcochran, sep = ";")
plot(analcochran)
ringkasancochran <- summary(analcochran)
jaringancochran <- biblioNetwork(datcochran, analysis = "co-occurrences", 
                                network = "authors",
                                n = NULL, sep = ";", short = FALSE, 
                                shortlabel = TRUE, remove.terms = NULL,
                                synonyms = NULL)
net <- networkPlot(jaringancochran, n = 30, type = "kamada", 
                   Title = "co-occurrences", labelsize = 1)

cat(ringkasancochran$MainInformation)
cat(ringkasanslovin$MainInformation)

ringkasancochran$MostProdCountries
ringkasanslovin$MostProdCountries

ringkasancochran$MostRelSources
ringkasanslovin$MostRelSources


# Population size and margin of error
N <- 1000
e <- 0.05

# Replace these with the actual simulation values
p_values <- c(0.5, 0.7, 0.95)
confidence_levels <- c(0.90, 0.95, 0.99)

# Slovin sample size
n_slovin <- N / (1 + N * e^2)

# Create comparison table
comparison <- expand.grid(p = p_values,  CI = confidence_levels)

# Calculate Z-score
comparison$Z <- qnorm(1 - (1 - comparison$CI)/ 2)

# Cochran sample size with FPC
comparison$Cochran <- with(comparison,
  (N * Z^2 * p * (1 - p)) /(e^2 * (N - 1) + Z^2 * p * (1 - p))
)

# Slovin 
comparison$Slovin <- n_slovin

# Calculate differences
comparison$Difference <- comparison$Cochran - comparison$Slovin

comparison$Absolute_Difference <- abs(comparison$Difference)

comparison$Relative_Difference <- 100 * comparison$Difference/ comparison$Slovin

# Round sample sizes 
comparison$Cochran_Ceiling <- ceiling(comparison$Cochran)

comparison$Slovin_Ceiling <- ceiling(comparison$Slovin)

# Display results
comparison <- comparison[order(comparison$CI, comparison$p),]

comparison[c(4,6),]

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




# Renderiza o relatório do Check-in #3 em PDF.
# Rode a partir de qualquer pasta: Rscript "_render.R" (ou source() no RStudio).
# Se o pandoc não for encontrado fora do RStudio, aponte RSTUDIO_PANDOC para a pasta do pandoc
# (ex.: a pasta bin/tools do Quarto).
args <- commandArgs(trailingOnly = FALSE)
arq  <- sub("^--file=", "", args[grep("^--file=", args)])
pasta <- if (length(arq)) dirname(normalizePath(arq)) else getwd()
if (Sys.getenv("RSTUDIO_PANDOC") == "" && !rmarkdown::pandoc_available()) {
  for (p in c("C:/Program Files/Quarto/bin/tools",
              file.path(Sys.getenv("LOCALAPPDATA"), "Programs/quarto/bin/tools"))) {
    if (file.exists(file.path(p, "pandoc.exe"))) { Sys.setenv(RSTUDIO_PANDOC = p); break }
  }
}
fmt <- Sys.getenv("CHECKIN_FORMAT", "pdf_document")
old <- setwd(pasta)
on.exit(setwd(old))
rmarkdown::render("checkin3_modelos.Rmd", output_format = fmt, envir = new.env())

 


REPORT_NAME = CTGProject
RMD_FILE = $(REPORT_NAME).Rmd
HTML_OUTPUT = $(REPORT_NAME).html
DATA_FILES = ctg-studies.csv


.PHONY: all clean


all: $(HTML_OUTPUT)
	@echo "Report build complete! Find $(HTML_OUTPUT) in the project root."

$(HTML_OUTPUT): $(RMD_FILE) $(DATA_FILES)
	@echo "Building HTML report from $<..."
	
	Rscript -e "rmarkdown::render('$<', output_format='html_document')"

clean:
	@echo "Cleaning up generated output files..."
	
	rm -f $(HTML_OUTPUT) $(REPORT_NAME).md 
	rm -rf $(REPORT_NAME)_files
	rm -f 01_pca_plot.pdf 02_tsne_plot.pdf 05_wordcloud_combined.pdf
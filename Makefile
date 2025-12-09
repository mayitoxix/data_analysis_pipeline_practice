.PHONY : all results_dat results_fig clean_dat clean_fig clean

# run entire report
all : report/count_report.html

# data
results_dat : results/isles.dat \
	results/abyss.dat \
	results/last.dat \
	results/sierra.dat

results/isles.dat : scripts/wordcount.py data/isles.txt
	python scripts/wordcount.py --input_file=data/isles.txt --output_file=results/isles.dat

results/abyss.dat : scripts/wordcount.py data/abyss.txt
	python scripts/wordcount.py --input_file=data/abyss.txt --output_file=results/abyss.dat

results/last.dat : scripts/wordcount.py data/last.txt
	python scripts/wordcount.py --input_file=data/last.txt --output_file=results/last.dat

results/sierra.dat : scripts/wordcount.py data/sierra.txt
	python scripts/wordcount.py --input_file=data/sierra.txt --output_file=results/sierra.dat

# figures
results_fig : results/figure/isles.png \
	results/figure/abyss.png \
	results/figure/last.png \
	results/figure/sierra.png

results/figure/isles.png : scripts/plotcount.py results/isles.dat
	python scripts/plotcount.py --input_file=results/isles.dat --output_file=results/figure/isles.png

results/figure/abyss.png : scripts/plotcount.py results/abyss.dat
	python scripts/plotcount.py --input_file=results/abyss.dat --output_file=results/figure/abyss.png

results/figure/last.png : scripts/plotcount.py results/last.dat
	python scripts/plotcount.py --input_file=results/last.dat --output_file=results/figure/last.png

results/figure/sierra.png : scripts/plotcount.py results/sierra.dat
	python scripts/plotcount.py --input_file=results/sierra.dat --output_file=results/figure/sierra.png

# generate report
report/count_report.html : report/count_report.qmd results_fig
	quarto render report/count_report.qmd

clean_dat : 
	rm -f results/isles.dat \
		results/abyss.dat \
		results/last.dat \
		results/sierra.dat

clean_fig :
	rm -f results/figure/isles.png \
		results/figure/abyss.png \
		results/figure/last.png \
		results/figure/sierra.png

clean : clean_dat \
	clean_fig
	rm -f report/count_report.html
	rm -rf report/count_report_files

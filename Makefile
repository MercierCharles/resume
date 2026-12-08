# make        -> build/Charles_Mercier_CV.pdf (full version if private.tex exists)
# make public -> build/Charles_Mercier_CV_public.pdf (what GitHub publishes)
.PHONY: all public clean
all:
	latexmk -pdf -interaction=nonstopmode -outdir=build -jobname=Charles_Mercier_CV resume.tex
public:
	mkdir -p build/public && cp -R resume.tex custom-commands.tex linkedin.jpeg src build/public/
	cd build/public && latexmk -pdf -interaction=nonstopmode -jobname=Charles_Mercier_CV_public resume.tex
	cp build/public/Charles_Mercier_CV_public.pdf build/
clean:
	rm -rf build

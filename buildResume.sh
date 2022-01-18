echo "Cleaning up old files..."
rm -rf ./out
mkdir out
echo "Building..."
lualatex -output-directory=./out/ ./src/resume.tex
mkdir out/dist
mv out/resume.pdf out/dist/resume.pdf
echo "Cleaning up old files..."
rm -rf ./out
mkdir out
echo "Building..."
lualatex -output-directory=./out/ ./src/cover_letter.tex
mkdir out/dist
mv out/cover_letter.pdf out/dist/cover_letter.pdf
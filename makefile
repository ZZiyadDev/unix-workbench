all: README.md

README.md: guessinggame.sh
	echo "# Guessing Game Project" > README.md
	echo "" >> README.md
	echo "## Date and Time" >> README.md
	date >> README.md
	echo "" >> README.md
	echo "## Lines of Code" >> README.md
	echo -n "Number of lines in guessinggame.sh: " >> README.md
	wc -l < guessinggame.sh >> README.md

clean:
	rm README.md
README.md: guessinggame.sh makefile
	echo "# Guessing Game" > README.md
	echo "" >> README.md
	echo "Date and time: $$(date)" >> README.md
	echo "" >> README.md
	echo "Lines of code: $$(wc -l < guessinggame.sh)" >> README.md

clean:
	rm -f README.md

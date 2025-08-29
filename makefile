# Makefile to generate README.md

README=README.md
SCRIPT=guessinggame.sh

all: $(README)

$(README):
	echo "# Guessing Game Project" > $(README)
	echo "" >> $(README)
	echo "Generated on: $$(date)" >> $(README)
	echo "" >> $(README)
	echo "Lines of code in $(SCRIPT): $$(wc -l < $(SCRIPT))" >> $(README)

clean:
	rm -f $(README)

#! /usr/bin/make -f 
BUILD_DIR:=pdf
files:=$(shell find . -name \*.md)

all:
	@echo ${files}
	@echo -- The documentation has been successfully generated and can be found in $(BUILD_DIR)/$(PDF_OUTPUT)

pdf:
	pandoc $@ -o ${pdf}/$*.pdf

clean:
	@rm -rf ${pdf}

.PHONY: all

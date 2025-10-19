#!/bin/bash

#finds all pdfs in current directory and all subdirectories and moves them to PDF_FILES directory

#if PDF_FILES directory does not exist, create it
if [ ! -d "PDF_FILES" ]; then
    mkdir PDF_FILES
fi

#finds all pdfs in current directory and all subdirectories
pdfs=$(find . -name "*.pdf")

#moves all pdfs to PDF_FILES directory
for pdf in $pdfs; do
    mv "$pdf" PDF_FILES 2> /dev/null
done

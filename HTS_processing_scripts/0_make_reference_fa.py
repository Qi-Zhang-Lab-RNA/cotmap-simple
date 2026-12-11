#!/usr/bin/env python3

# Python script that makes a directory containing .fa sequence files for each transcriptional intermediate.
# Accept a transcript template sequence (as a string) and output fasta files for each intermediate length along the template.

# FMNTA:
# GATTGTATCCTTCGGGGCAGGGTGGAAATCCCGACCGGCGGTAGTAAAGCACATTTGCTTTAGAGCCCGTGACCCGTGTGCATAAGCACGCGGTGGATTCAGTTTAAGCTGAAGCCGACAGTGAAAGTCTGGATGGGAGAAGGATGATGAGCCGCTATGCAAAATGTTTAAAAATGCATAGTGTTATTTCCTATTGCGTAAAATACCTAAAGCCCCGAATTTTTTATAAATTCGGGGCTTTTTTGACGGTAAATAACAAAAGAGGGGAGGGAAACAA

import sys
import argparse
import Bio.Seq
import Bio.SeqIO
import os

parser = argparse.ArgumentParser()
parser.add_argument("template", type = str, help = "input template sequence")
parser.add_argument("name", type = str, help = "input name for output directory")

args = parser.parse_args()
template = args.template
name = args.name

# Make a directory for the output files
if not os.path.exists(name + "_RefFa"):
	os.mkdir(name + "_RefFa")

# Make a list of all possible lengths of the template sequence
lengths = list(range(9, len(template) + 1))
# Make a list of all intermediate transcript sequences of tempalte sequence
int_names = []
transcripts = []
for i in lengths:
	# int_names.append(name + "_" + str(i).zfill(3))
	# print(i)
	# transcripts.append("atgtagtaaggaggttgtatggaagac" + template[0:i] + "ctagatcgcaactcgggcaccaaggac")
	# print(transcripts[-1])
	# print the int_names and transcripts lists to a .csv file
	with open(name + "_RefFa/" + name + "_" + str(i).zfill(3) + ".fa", 'w') as f:
		f.write(">{}\n".format(name + "_" + str(i).zfill(3)))
		f.write("atgtagtaaggaggttgtatggaagac" + template[0:i] + "ctagatcgcaactcgggcaccaaggac")
# zip the two lists together

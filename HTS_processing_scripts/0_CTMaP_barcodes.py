#!/usr/bin/env python3

import argparse

def parse_arguments():
    parser = argparse.ArgumentParser()
    parser.add_argument('fa_file', type=str, help='A fasta file containing DNA template for cotranscriptional experiments')
    parser.add_argument('output_file', type=str, help='A file to write the output to')
    parser.add_argument('--offset', '-off',type=int, required=False, default=1, help='The offset to use when generating numbered barcodes. FMNTA = 3')
    parser.add_argument('--barcode_3pfragment', '-3p',type=str, required=False, default='CTAGA', help='The length of the barcode to generate')
    parser.add_argument('--window', '-w', type=int, required=False, default=8, help='The length of the 3prime window to use when generating barcodes. FMNTA = 10')
    return parser.parse_args()

def main():
    args = parse_arguments()
    with open(args.fa_file, 'r') as f:
        seq = f.readlines()[1]
        seq = seq.upper()
    barcodes = []
    for i in range(len(seq) - args.window):
        barcodes.append(seq[i:i+args.window])
    barcode_dict = {}
    for i, barcode in enumerate(barcodes):
        barcode_dict[i + args.offset + args.window-1] = barcode + args.barcode_3pfragment
    with open(args.output_file, 'w') as f:
        # f.write('Barcode,Sequence\n')
        for k, v in barcode_dict.items():
            f.write(f'{k},{v}\n')
if __name__ == '__main__':
    main()
basedir=$(pwd)
for j in *N*M_*/; do
	cd $j
	echo "~~~~~~~~WITHIN SET $j ~~~~~~~~"
	# echo $(pwd)
	while read line; do
		i=$(echo $line | cut -d "," -f 1)
		# offset=29 # offset numbers in barcode.csv to match transcript number
		# i=$((j-offset))
		# i=$(printf "%03d" $i)
		barcode=$(echo $line | cut -d "," -f 2)
		job_script="${i}_sort.slurm"
		echo "#!/bin/bash" > $job_script
		echo "#SBATCH -p general" >> $job_script
		echo "#SBATCH -N 1" >> $job_script
		echo "#SBATCH -n 1" >> $job_script
		echo "#SBATCH --mem=4g" >> $job_script
		echo "#SBATCH -t 0-00:10:00" >> $job_script
		echo "#SBATCH --mail-type=FAIL" >> $job_script
		echo "#SBATCH --mail-user=emfaison@live.unc.com" >> $job_script
		echo "module purge" >> $job_script
		echo "module load seqkit" >> $job_script
		echo "" >> $job_script
		echo "mkdir $i" >> $job_script
		echo "mkdir $i/mod" >> $job_script
		echo "seqkit grep -s -p $barcode ./*_merged.fastq -o $i/mod/$i.fastq" >> $job_script
		echo "$i"
		# check if mod_loose has a file in it, if not, submit job
		if [ ! -f "$i/mod/$i.fastq" ]; then
			sbatch $job_script
			sleep 0.2s
		fi
	done < ~/CTMaP/FMNTA_barcodes.csv
	cd $basedir
	sleep 60s
done
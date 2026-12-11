basedir=$(pwd)
for j in *N*M_*/; do
	cd $j
	set=$(pwd | sed 's/.*\///')
	basedir_plus1=$(pwd)
	for i in ./*/; do
		cd $i
		# make a variable, mir, that is the name of the directory
		transcript=$(pwd | sed 's/.*\///')
		minus1=$(echo "$transcript - 1" | bc)
		plus1=$(echo "$transcript + 1" | bc)
		# subtract 29 from transcript and store as fa_transcript
		fa_transcript=$((transcript-29))
		fa_transcript=$(printf "%03d\n" $fa_transcript)
		ztranscript=$(printf "%03d\n" $transcript)
		job_script="${transcript}_${set}_shapemapper.slurm"
		echo "Making job script $job_script"
		echo "#!/bin/bash" > $job_script
		echo " " >> $job_script
		echo "#SBATCH -p general" >> $job_script
		echo "#SBATCH -N 1" >> $job_script
		echo "#SBATCH -n 1" >> $job_script
		echo "#SBATCH --mem=1g" >> $job_script
		echo "#SBATCH -t 0-0:30:00" >> $job_script
		echo "#SBATCH --mail-type=FAIL" >> $job_script
		echo "#SBATCH --mail-user=emfaison@live.unc.com" >> $job_script
		echo "  " >> $job_script
		echo "  " >> $job_script
		# Transcript Smoothing using i, i+1, i-1 
		# echo "shapemapper --name ${transcript}_${set} --target ~/CTMaP/HIVL3G_RefFa/HIVL3G_${ztranscript}.fa --amplicon --overwrite --min-depth 50 --min-mutation-separation 1 --modified --unpaired-folder ./mod_smooth --out ${transcript}_${set}_single_smooth" >> $job_script
		# echo "shapemapper --name ${transcript}_${set} --target ~/CTMaP/FMNTA_RefFa/FMNTA_${ztranscript}.fa --amplicon --overwrite --min-depth 50 --min-mutation-separation 1 --modified --unpaired-folder ./mod_smooth --out ${transcript}_${set}_single_smooth" >> $job_script
		# echo "shapemapper --name ${ztranscript}_${set} --target ~/CTMaP/FMNTA_RefFa/FMNTA_${ztranscript}.fa --amplicon --output-parsed-mutations --overwrite --min-depth 50 --min-mutation-separation 1 --modified --unpaired-folder ./mod_smooth --out single_smooth" >> $job_script
		# echo "shapemapper --name ${ztranscript}_${set} --target ~/CTMaP/FMNTA_RefFa/FMNTA_${ztranscript}.fa --amplicon --output-parsed-mutations --overwrite --min-depth 1000 --min-mutation-separation 1 --modified --unpaired-folder ./mod_smooth --out single_smooth_1000min" >> $job_script
		# echo "minus1=$(echo "$transcript - 1" | bc)" >> $job_script
		# echo "plus1=$(echo "$transcript + 1" | bc)" >> $job_script
		echo "mkdir mod_smooth" >> $job_script
		echo "cat mod/${transcript}.fastq ../${plus1}/mod/${plus1}.fastq ../${minus1}/mod/${minus1}.fastq > mod_smooth/${transcript}.fastq" >> $job_script
		echo "shapemapper --name ${ztranscript}_${set} --target ~/CTMaP/FMNTA_RefFa/FMNTA_${fa_transcript}.fa --amplicon --output-parsed-mutations --overwrite --min-depth 1000 --min-mutation-separation 1 --modified --unpaired-folder ./mod_smooth --out 20260220" >> $job_script

		# No Smoothing, just transcript i
		# echo "shapemapper --name ${ztranscript}_${set} --target ~/CTMaP/FMNTA_RefFa/FMNTA_${ztranscript}.fa --amplicon --output-parsed-mutations --overwrite --min-depth 50 --min-mutation-separation 1 --modified --unpaired-folder ./mod --out single_rough" >> $job_script

		# check if ${mir}_${set}_TotalUnmod exists and if not, submit job
		# if [ ! -d "20260220" ]; then
		# 	sbatch $job_script
		# 	echo "Submitted job for $i in set $j"
		# 	sleep 0.1s
		# fi

		# check if 20260220 has a *_profile.txt file and if not, submit job
		if [ ! -f "20260220/*_profile.txt" ]; then
			sbatch $job_script
			echo "Submitted job for $i in set $j"
			sleep 0.1s
		fi

		# if [ -d "single_smooth" ]; then 
		# 	#check the number of lines in mod_smooth/*.fastq
		# 	if [ $(wc -l < mod_smooth/*.fastq) -gt 400000 ]; then
		# 		echo "module purge" >> $job_script
		# 		echo "module load anaconda" >> $job_script
		# 		echo "conda deactivate" >> $job_script
		# 		echo "unset PYTHONPATH" >> $job_script
		# 		echo "conda activate DanceMapper" >> $job_script
		# 		echo "python /proj/kweeks/bin/DanceMapper/DanceMapper.py --mod single_smooth/*_Modified_*.mut --prof single_smooth/*_profile.txt --out ${ztranscript}_${set} --fit --pair --ring" >> $job_script
		# 		sbatch $job_script
		# 		echo "Submitted DanceMapper job for $i in set $j"
		# 		sleep 0.1s
		# 	fi
		# fi

		# sbatch $job_script
		# echo "Submitted job for $i in set $j"
		# sleep 0.1s

		if [[ $transcript == *0 ]]; then 
			sleep 5s
			fi
		cd ..
	done
	cd $basedir
	# echo "30 second cooldown before next set"
	# sleep 2m
	# echo $(pwd)
done



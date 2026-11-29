set terminal pngcairo size 1200,700 enhanced font "Arial,13"
set output 'reports/charts/record_counts_by_route.png'

set title 'Record Counts by Route' font ",18"
set xlabel 'Route'
set ylabel 'Number of Records'

set style data histograms
set style histogram clustered gap 1
set style fill solid 0.8
set boxwidth 0.8

set xtics rotate by -45
set grid ytics
set key outside bottom center horizontal
set border 3

plot 'reports/charts/record_counts_by_route.dat' using 2:xtic(1) title 'On-time', \
     '' using 3 title 'Delayed', \
     '' using 4 title 'Major Delay (subset of delayed)'

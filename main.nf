/*
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    MAIN PIPELINE LOGIC
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
*/

include { COASSEMBLY                      } from './modules'

workflow {

  // Warning : be sure to use prepared_reads as input !

  // Using the GET_READS_PAIRS workflow
  prepared_reads_ch = GET_READS_PAIRS( Channel.fromPath( params.prepared_reads) )


  // Go with co-assemblies
  println "*You do both individual and coassembly steps*"

  /*
  * Create the `type_ch` channel using the 'type' column from the metadata
  * Example :
  *[66b, rumen]
  *[67b, milk]
  *[68b, milk]
  */
  Channel
    .fromPath(params.coassembly_file)
    .splitCsv(header: true, sep: "\t")
    .map{ row-> 
          def key_part1 = row.sample_read.toString().tokenize('_').get(0)
          return tuple(key_part1, "${row.coassembly_group}")
        }
    .distinct()
    .set { type_ch }

  /*
  * Create the `reads_plus_ch` channel
  * First we join the information of the sample type to the reads_ch
  * Both channels have the sampleID as primary key
  * Then we move this information at the beginning of the tuple so it can be
  * used as a new key
  * After a groupTuple allows to regroup all reads belonging to the same type
  * Example :
  * [rumen, [.../renamed/66b_R1.fastq.gz], [.../renamed/66b_R2.fastq.gz], [66b]]
  * [milk, [.../renamed/67b_R1.fastq.gz, .../68b_R1.fastq.gz], [.../renamed/67b_R2.fastq.gz, .../renamed/68b_R2.fastq.gz], [67b, 68b]]
  */
  prepared_reads_ch.join(type_ch)
                    .map { row-> 
                            def a = row[0]
                            def b = row[1]
                            def c = row[2]
                            def d = row[3]
                          return tuple(d,b,c,a)
                        }
                    .groupTuple()
                    .view()
                    .set {reads_plus_ch}
  
  COASSEMBLY(reads_plus_ch)

}


/*
This workflow creates the `read_pairs_ch` channel that emits tuples containing
three elements: the pair ID, the first read-pair file and the se${PARTITION} cond read-pair
file.
*/

workflow GET_READS_PAIRS {
    
    println "You are using the *GET_READS_PAIRS* subworkflow."

    take: data
    
    main:
       data.flatten()
       .filter( ~/^.*R1.fastq.gz/ )
       .map { file ->
          def key = file.name.toString().tokenize('_').get(0)
          return tuple(key, file)
       }
       .set { R1_ch }
      
       data.flatten()
       .filter( ~/^.*R2.fastq.gz/ )
       .map { file ->
          def key = file.name.toString().tokenize('_').get(0)
          return tuple(key, file)
       }
       .set { R2_ch }

      R1_ch.join(R2_ch)
      .set { read_pairs_ch}

    emit:
      read_pairs_ch

}

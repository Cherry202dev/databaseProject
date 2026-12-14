# databaseProject

DISCLAIMER

Table Data Import Wizard was used for the importation. The files are split up for easier import. However, if wanted the animalEverything.csv, birdEverything.csv, and reptileEverything.csv has every column related to the project.

REQUIREMENTS:
MySQL 8.0 or later

INSTRUCTIONS
1. Create a new database within MySQL Workbench.
   
2. Open and execute the zooTables.sql file.
   
3. You can either follow use 3a instructions to use large amount of data or 3b to use 15-30 entries per table.
  
   3a. Use the databaseData folder to find the employee and customer generater code. Execute them if you would like (some is already generated if you would like to use pre-generated files) and then use the rest of the files to populate the database.
   - First execute the genus.csv and habitat.csv files.
   - Next, the species.csv and then speciesHabitat.csv.
   - Next, animal.csv then the bird.csv and finally reptile.csv.
   - Finally, use the employee.csv, vet.csv, cusotmer.csv, and membership.csv files to populate the reaming tables.

   3b. Just import the sampleDate.sql file.

5. Use test.sql to see possible queries.
   
CONTENTS

1. Python code to generate unique employees or customers. (credit goes to Connor Pearson for creating the python code).
2. Zoo tables
3. Sample data
4. querie examples

RESULTS

A starter Zoo database that allow users to use a functioning database containing 
zoo-related tables for business practice or simply additional SQL practice.

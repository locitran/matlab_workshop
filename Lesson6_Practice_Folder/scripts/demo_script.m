% Demo script for Lesson 6: Files and Folders

filename = fullfile('data', 'myfile1.csv');

disp('Checking whether the CSV file exists:')
disp(exist(filename, 'file'))

disp('Displaying the CSV file:')
type(filename)

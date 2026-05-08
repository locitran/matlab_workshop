---
tags: Matlab Workshop
---

# Lesson 6 Improved: Files and Folders

[TOC]

:::info
For unfamiliar commands,
- Use `doc` when you want the full documentation page with examples.
- Use `help` when you want a quick command-window summary.
:::

## 1. Useful command lines

| Command | Function |
|---------|----------|
| `pwd` | Show the current folder. |
| `ls` | List files and folders in the current folder. |
| `cd` | Change the current folder. |
| `mkdir` | Create a new folder. |
| `exist` | Check whether a file or folder exists. |
| `fullfile` | Build a file path safely across operating systems. |

| Command | Important Syntax | Meaning |
|---------|------------------|---------|
| `exist` | `exist(name, type)` | Check whether `name` exists as a file, folder, variable, or other object. |
| `fullfile` | `fullfile(folder, filename)` | Join folder and file names into one valid path. |

Examples:

```matlab
exist('data', 'dir')                 % returns typeID 7 if the folder exists
exist('myfile1.csv', 'file')         % returns typeID 2 if the file exists
fullfile('data', 'myfile1.csv')      % creates 'data/myfile1.csv' or 'data\myfile1.csv'
```
Search for `typeID`: [MathWorks exist documentation](https://www.mathworks.com/help/matlab/ref/exist.html)

:::warning 
**Exercise:** Please download this folder and place it inside your working directory.
Can you use the commands above to check:
1. Which folder are you currently in?
2. What files and folders are inside `Lesson6_Practice_Folder`?
3. How can you move into the `data` folder and then move back?
4. Does `myfile1.csv` exist inside the `data` folder?
5. Can you create a new folder named `student_results`?
6. How can you create the path to `data/myfile1.csv` using `fullfile`?
:::

## 2. Read/Write Custom Text Files

In this section, we introduce these low-level file I/O operators:

| Function | What It Does |
|----------|--------------|
| `fopen` | Open a file for reading, writing, or appending. |
| `fgetl` | Read one line from a file and remove the newline character. |
| `fgets` | Read one line from a file and keep the newline character. |
| `fprintf` | Write formatted text to a file. |
| `fclose` | Close an open file. |

Assume your working directory is `Lesson6_Practice_Folder`. 
If you run this command `exist("data/Life_X_Y_Z.txt", "file")`, it should return 2.

The file contains sequence names and sequences:
```text
>Life_X
CBGECHEFDEBHGCFHDBFCBEAEB
>Life_Y
CASDCASDCASDCASDCASDCD
>Life_Z
SADFBXCBTHRE
```

Let's extract name and sequence in 'Life_X_Y_Z.txt' file
```matlab
inputFile = fullfile('data', 'Life_X_Y_Z.txt');
outputFile = fullfile('results', 'sample_output.txt');

inputID = fopen(inputFile, 'r');
if inputID == -1
    error('Cannot open input file: %s', inputFile)
end

outputID = fopen(outputFile, 'w');
if outputID == -1
    fclose(inputID);
    error('Cannot open output file: %s', outputFile)
end

while true
    nameLine = fgetl(inputID);
    if ~ischar(nameLine)
        break
    end

    sequenceLine = fgets(inputID);
    if ~ischar(sequenceLine)
        break
    end

    sequenceName = nameLine(2:end);
    sequence = strtrim(sequenceLine);

    fprintf(outputID, 'Sequence Name: %s\n', sequenceName);
    fprintf(outputID, 'Sequence: %s\n', sequence);
    fprintf(outputID, 'Sequence Length: %d\n', length(sequence));
end

fclose(inputID);
fclose(outputID);
```

:::warning
**Exercise**: Let us say we want to save the results of a sequence analysis to a text file. For example, we may want to report the sequence name, sequence, and sequence length.

Assume we already have these variables:

```matlab!
seq_names = {'Life_X', 'Life_Y', 'Life_Z'};
sequences = {'CBGECHEFDEBHGCFHDBFCBEAEB', 'CASDCASDCASDCASDCASDCD', 'SADFBXCBTHRE'};
seq_lengths = [25, 22, 12];
```

Using these variables, write code to create `sequences_output.txt` inside the `results` folder with this format:

```bash!
Sequence Name: Life_X
Sequence: CBGECHEFDEBHGCFHDBFCBEAEB
Sequence Length: 25
--------------------------
Sequence Name: Life_Y
Sequence: CASDCASDCASDCASDCASDCD
Sequence Length: 22
--------------------------
Sequence Name: Life_Z
Sequence: SADFBXCBTHRE
Sequence Length: 12
--------------------------
```

Please use this template
```matlab!
% Open a new file to write the results
outputFile = fullfile(...);
outputID = fopen(...);

for i = 1:length(seq_names)
    % syntax: fprintf(fileID, yourFormat, yourVariable)

    % Write the sequence name
    fprintf(...);
    
    % Write the sequence
    fprintf(...);
    
    % Write the sequence length
    fprintf(...);
    
    fprintf(outputID, '--------------------------\n');
end

fclose(...);
```
:::

:::spoiler Answer
```matlab!
% Open a new file to write the results
outputFile = fullfile('results', 'sequences_output.txt');
outputID = fopen(outputFile, 'w');

for i = 1:length(seq_names)
    fprintf(outputID, 'Sequence Name: %s\n', seq_names{i});
    fprintf(outputID, 'Sequence: %s\n', sequences{i});
    fprintf(outputID, 'Sequence Length: %d\n', seq_lengths(i));
    fprintf(outputID, '--------------------------\n');
end

fclose(outputID);
```
:::spoiler

:::info
Syntax: `fileID = fopen(filename, permission)`

`fileID` - An integer file identifier
`filename` — Name of file to open
`permission` -  File access type
'r' (default) | 'w' | 'a' | 'r+' | 'w+' | 'a+' | 'A' | 'W' | ...

| Mode | Description                                  |
|------|----------------------------------------------|
| `r`  | Read only.                                   |
| `w`  | Write only, creates/truncates file.          |
| `a`  | Append, creates file if it doesn't exist.    |
| `r+` | Read and write.                              |
| `w+` | Read/write, creates/truncates file.          |
| `a+` | Read/append, creates file if it doesn't exist.|
| `A`  | Append without buffer flush.                 |
| `W`  | Write without buffer flush.                  |

Syntax: `fprintf(fileID,formatSpec,A1,...,An)`

`fileID` - File identifier
`formatSpec` - Format of the output fields, specified using formatting operators
![Screenshot 2024-11-11 at 4.36.20 PM](https://hackmd.io/_uploads/ByMGfHkf1g.png)

`%`: start operator
`u`: end operator with conversion character (e.g. )

| Conversion Character | Description    | Example Output    |
|----------------------|----------------|-------------------|
| `%d`    | Signed decimal integer    | `42`|
| `%s`	  | String	                  | `"Hello"`|
| `%f`	  | Floating-point number	  | `3.141590`|
| `%c`	  | Character	              | `A`|
| `%e`	  | Scientific notation      |`1.234500e+04`|

`Precision`: Number of digits to the right of the decimal point e.g. '%.4f'
`A1,...,An` — Numeric or character arrays
:::

## 3. Useful Read-and-Write Functions for Common Data Files

| Function | What It Does |
|----------|----------|
| `readtable` | Read a file into a table. Best when the file has column names or mixed data types. |
| `readmatrix` | Read a file into a numeric matrix. Best when the file is mostly numbers. |
| `readcell` | Read a file into a cell array. Best when the file has mixed text and numbers. |
| `writetable` | Write a table to a file. |
| `writematrix` | Write a numeric matrix to a file. |
| `writecell` | Write a cell array to a file. |

`readtable` reads a CSV or Excel file into a MATLAB table. A table is useful because it keeps the column names together with the data.
For example, `myfile1.csv` is inside the `data` folder:

```text
A,B,C,D
6,8,3,1
5,4,7,3
2,6,7,10
2,2,8,2
2,7,5,9
```

Assume your working directory is `Lesson6_Practice_Folder`, we use `readtable` to read `myfile1.csv` file:
```matlab
filename = fullfile('data', 'myfile1.csv');
t = readtable(filename);
t
```

You can also check the column names:
```matlab
t.Properties.VariableNames
```

You can access one column using dot notation:
```matlab
t.A
t.B
```

You can calculate the mean of one column:
```matlab
meanA = mean(t.A);
```

You can calculate the mean of every column:
```matlab
columnMeans = varfun(@mean, t, 'OutputFormat', 'uniform');
```

Write the Result to a CSV File with `writetable`
```matlab
% Create a new table for the summary
summaryTable = table;
summaryTable.Variable = t.Properties.VariableNames';
summaryTable.Mean = columnMeans';

outputFile = fullfile('results', 'summary.csv');
writetable(summaryTable, outputFile);
```

---

## Final Summary

The three most important ideas are:

| Skill | MATLAB Commands | Why It Matters |
|------|-----------------|----------------|
| Know where MATLAB is working | `pwd`, `ls`, `dir`, `cd`, `mkdir`, `exist`, `fullfile` | Prevents file location errors |
| Use low-level file I/O | `fopen`, `fgetl`, `fprintf`, `fclose` | Handles custom text formats |
| Read and write common data files | `readmatrix`, `readtable`, `readcell`, `writematrix`, `writetable`, `writecell` | Handles CSV and spreadsheet-like data |


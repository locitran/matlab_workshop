# Lesson 6 Practice Folder

Use this folder to practice MATLAB file and folder commands.

## Goal

Students should practice:

| Command | Practice Task |
|---------|---------------|
| `pwd` | Show the current folder. |
| `ls` | List files and folders. |
| `dir` | List files and folders with details. |
| `cd` | Move into another folder. |
| `mkdir` | Create a new folder. |
| `exist` | Check whether a file or folder exists. |
| `fullfile` | Build a path to a file. |

## Suggested Live Demo

Start in MATLAB. Change into this folder first.

```matlab
cd('Lesson6_Practice_Folder')
```

Then run:

```matlab
pwd
ls
dir
```

Move into the `data` folder:

```matlab
cd('data')
pwd
ls
```

Go back to the practice folder:

```matlab
cd ..
```

Check whether files and folders exist:

```matlab
exist('data', 'dir')
exist('data/myfile1.csv', 'file')
exist('missing_file.csv', 'file')
```

Create a new folder:

```matlab
mkdir('student_results')
exist('student_results', 'dir')
```

Build a file path using `fullfile`:

```matlab
filename = fullfile('data', 'myfile1.csv');
exist(filename, 'file')
type(filename)
```

## Folder Structure

```text
Lesson6_Practice_Folder
├── README.md
├── data
│   ├── Life_X_Y_Z.txt
│   └── myfile1.csv
├── notes
│   └── workshop_notes.txt
├── results
│   └── sample_output.txt
└── scripts
    └── demo_script.m
```

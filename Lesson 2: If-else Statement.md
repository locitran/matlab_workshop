---
tags: Matlab Workshop
---

# Lesson 2: If-else Statement

:::info
If-else statements are used to make decisions based on logical conditions.
:::

## Playing Hide and Seek
![children-playing-hide-seek-cartoon-vector_504403-460](https://hackmd.io/_uploads/ByhzQ6b0A.jpg)

```
IF I find someone:
    I will tag them
ELSE:
    Continue searching
END
```

If we have multiple conditions, we use `elseif`. 
```
IF I find my friend:
    I will tag my friend
ELSEIF I find my teacher:
    I will say hi
ELSE:
    Continue searching
END
```
:::danger
What if both conditions are true? 
:::

- Only the first true branch runs in an `if-elseif-else` block.
- Branch order matters. Put the highest-priority condition first.
```text
Do I find my friend?
|-- Yes -> I will tag my friend
|-- No  -> Do I find my teacher?
          |-- Yes -> I will say hi
          |-- No  -> Continue searching
```

:::danger
What is the result of a condition? 
:::

A condition gives a logical result: either `true` or `false`.

For example:
```matlab
x = 10;
x > 5
```
The result is `true`. This means the condition is satisfied.

Now let us use this condition inside an `if-else` statement:

```matlab
x = 10;

if x > 5
    disp('x is greater than 5')
else
    disp('x is not greater than 5')
end
```

Since `x > 5` is `true`, MATLAB runs the code inside the `if` block and displays `x is greater than 5`.

We often build conditions using comparison operators or combine conditions using logical operators.

For example:
```matlab
score = 85;
attendance = 90;
score >= 80 && attendance >= 75
```

| Comparison operators | Logical operators |
|---|---|
| `==` equal to | `&&` and |
| `~=` not equal to | `\|\|` or |
| `>` greater than | `~` not |
| `<` less than |  |
| `>=` greater than or equal to |  |
| `<=` less than or equal to |  |

Today, we will practice logical conditions and explore several built-in functions to check datatype in MATLAB.

## Calculating your grade

:::warning
You have 8 homework assignments in total, we take the highest 5 to decide your overall score, which account for 80% of your score. The remaining 20% are Math quiz.

Here is your grade based on your overall score.
![image](https://hackmd.io/_uploads/ryzH71jaC.png)
Now we write a code to output one's grade.
:::

Loci did very well on his homework with the following scores:

|           | HW1 | HW2 | HW3 | HW4 | HW5 | HW6 | HW7 | HW8 | MQ1 | MQ2 |
|-----------|-----|-----|-----|-----|-----|-----|-----|-----|-----|-----|
| Score     | 90  | 85  | 92  | 88  | 95  | 75  | 80  | 70  | 80  | 70  |

:::spoiler
$$
loci\_overScore = \frac {95 + 92 + 90 + 88 + 85}{5}*0.8 + \frac {80+70}{2}*0.2 = 87 \rightarrow A
$$
:::

Chris, on the opposite, didn't perform that well with the following scores:

|           | HW1 | HW2 | HW3 | HW4 | HW5 | HW6 | HW7 | HW8 | MQ1 | MQ2 |
|-----------|-----|-----|-----|-----|-----|-----|-----|-----|-----|-----|
| Score     | 60  | 65  | 58  | 55  | 70  | 72  | 67  | 66  | 75  | 80  |

:::spoiler
$$
chris\_overScore = \frac {72 + 70 + 67 + 66 + 65}{5}*0.8 + \frac {75 + 80}{2}*0.2 = 69.4 \rightarrow C+
$$
:::


To make it simple, we use a smaller grade scale:
- `A`: `overallScore >= 85`
- `B`: `overallScore >= 70`
- `C`: `overallScore >= 60`
- `X`: otherwise

```matlab=
loci_scores = [90, 85, 92, 88, 95, 75, 80, 70]; % INPUT scores
loci_quizScores = [80, 70]; % INPUT quizScores

% Sort homework scores in descending order
sortedScores = sort(loci_scores, 'descend');

% Take the highest 5 scores
highestScores = sortedScores(1:5);
overallScore = mean(highestScores) * 0.8 + mean(loci_quizScores) * 0.2;

% Assign a grade
if 
    ...
elseif 
    ...
else
    ...
end
```

:::spoiler
```matlab
if overallScore >= 85
    disp('Grade: A')
elseif overallScore >= 70
    disp('Grade: B')
elseif overallScore >= 60
    disp('Grade: C')
else
    disp('Grade: X')
end
```
The full grading scale is built in exactly the same way by adding more `elseif` branches.
:::
In this example, we use `if-elseif-else` to check the value of a variable such as `overallScore`. Next, we will see that conditions can also be used to check the datatype of a variable. For example, instead of asking whether `overallScore >= 85`, we may ask whether a variable is numeric, logical, or a string before deciding what to do with it.

## Built-in functions to check datatype in MATLAB

MATLAB provides several built-in functions to check the datatype of a variable.

| Function | Meaning |
|---|---|
| `class(x)` | shows the datatype of `x` |
| `isnumeric(x)` | checks whether `x` is numeric |
| `ischar(x)` | checks whether `x` is a character array |
| `isstring(x)` | checks whether `x` is a string |
| `islogical(x)` | checks whether `x` is logical |
| `isa(x, 'double')` | checks whether `x` belongs to a specific datatype |

Simple example:

```matlab
x = 87;

if isnumeric(x)
    disp('x is numeric')
else
    disp('x is not numeric')
end
```

## Counting mismatches in two equal-length sequences

:::warning
Suppose we have two nucleotide sequences:
- Sequence 1: `ACGTAC`
- Sequence 2: `ACGTAT`

In this example, we want to count how many positions are different between the two sequences.
:::

### Step 1. Check datatype

Before comparing two sequences, we should first make sure they are stored as character arrays.

```matlab
seq1 = 'ACGTAC';
seq2 = 'ACGTAT';

ischar(seq1)
ischar(seq2)
```

If both results are `true`, then MATLAB recognizes both inputs as character arrays.

### Step 2. Check sequence length

Now we make sure the two sequences have the same length.

```matlab
length(seq1) == length(seq2)
```

If the result is `true`, then MATLAB can compare the two sequences position by position.

### Step 3. Compare two sequences

Now we compare them position by position:

```matlab
mismatches = (seq1 ~= seq2)
```

The result is a logical array:

```matlab
0 0 0 0 0 1
```

Here:

- `0` means the two nucleotides are the same at that position.
- `1` means the two nucleotides are different at that position.

### Step 4. Count the number of mismatches

We can use `sum` to count how many mismatches there are.

```matlab
numMismatches = sum(mismatches)
```

In this example, the result is `1` because the two sequences differ at one position.

### Step 5. Use `if-else` to report the result

This is the decision structure for this example:

```text
Are both inputs character arrays?
|-- No  -> Display: Both sequences must be character arrays
|-- Yes -> Do the two sequences have the same length?
          |-- No  -> Display: Sequences must be of the same length
          |-- Yes -> Is there any mismatch?
                    |-- Yes -> Display mismatch positions and number of mismatches
                    |-- No  -> Display: The sequences are identical
```

:::spoiler
```matlab
seq1 = 'ACGTAC';
seq2 = 'ACGTAT';

if ~ischar(seq1) || ~ischar(seq2)
    disp('Error: Both sequences must be character arrays.')
elseif length(seq1) ~= length(seq2)
    disp('Error: Sequences must be of the same length.')
else
    mismatches = (seq1 ~= seq2);

    if sum(mismatches) > 0
        numMismatches = sum(mismatches);
        disp('Nucleotide mismatches (1 = mismatch, 0 = match):')
        disp(mismatches)
        fprintf('Total number of mismatches: %d
', numMismatches)
    else
        disp('The sequences are identical.')
    end
end
```
:::


:::info
### Take-Home exercise
Given the temperature (in Celsius) per day, can you tell me whether the weather on that day is hot, warm, or cold. Use `if-else` statement to do this.  

Rules:

- If the input is not numeric, display `Invalid input`
- If the temperature is below 15°C, display `Cold`
- If the temperature is between 15°C and 25°C, display `Warm`
- If the temperature is above 25°C, display `Hot`

| Temperature (°C) | Expected output |
|---|---|
| `10` | `Cold` |
| `18` | `Warm` |
| `30` | `Hot` |
| `'high'` | `Invalid input` |

[Please put in this GitHub Classroom your matlab code for this take-home exercise.](https://classroom.github.com/a/jK8tyj3E)
:::

:::warning
### How to submit the code?
**Step 1**: After clicking the link above, you need to accept the assignment first by looking for your name then click.
**Step 2**: Once you accepted the assignment, you will be redirected to another page just like the screenshot below. Click the link `https://`
![Screenshot from 2024-10-03 10-52-52](https://hackmd.io/_uploads/HkofwFjRR.png)

**Step3**: Click "uploading an existing file" link to upload your matlab code. 
![Screenshot from 2024-10-03 10-45-02](https://hackmd.io/_uploads/BJmrHtiCC.png)
![Screenshot from 2024-10-03 10-58-12](https://hackmd.io/_uploads/BypIuFiRC.png)

:::

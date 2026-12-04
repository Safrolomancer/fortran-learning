# Strings and characters exercises

Build the worked solutions with `./scripts/build_examples.sh 11-strings`. They appear in `build/examples/exercises/11-strings/`.

## Format a name label

Read one line of up to 40 characters. Preserve spaces between names and remove blanks at both ends. For `  Ada Byron   `, print `Name: Ada Byron`. For an empty line, a line of blanks, or end of input, print `Name is required.`. Reject longer lines. [Worked solution](name_label.f90)

## Split a label

Read a line of up to 40 characters and find its first colon with `INDEX`. Use substrings to split the line into two parts. For `mode:edit`, print `Key = mode` and `Value = edit` on separate lines. For `mode:`, `mode`, a blank key or value, or end of input, print `Expected key:value.`. Reject lines longer than 40 characters. [Worked solution](split_label.f90)

## Align a word

Read a word with optional leading and trailing blanks into a field of length eight. The formatted read uses the first eight characters and pads short records. Display each adjusted value between brackets. For `  draft`, print `Left = [draft   ]`, `Right = [   draft]`, and `Word length = 5` on separate lines. [Worked solution](align_word.f90)

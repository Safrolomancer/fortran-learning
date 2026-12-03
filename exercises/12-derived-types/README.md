# Derived types exercises

Build the worked solutions with `./scripts/build_examples.sh 12-derived-types`. They appear in `build/examples/exercises/12-derived-types/`.

## Copy a note

Define a note with a title and an archive flag that defaults to false. Construct `Chapter 1`, copy it with intrinsic assignment, then archive the copy. Print `Chapter 1 original archived = F` and `Chapter 1 backup archived = T` on separate lines. [Worked solution](independent_copy.f90)

## Find the first unread article

Store `Intro`, `Types`, and `Summary` in an array of article records. Mark only `Intro` as read. Find the first false value of the read component with `FINDLOC` or a loop and print `First unread = Types`. Mark all articles as read and print `All articles read.` when the search finds no match. [Worked solution](first_unread.f90)

## Encapsulate a counter

Put a counter type in a module, make its integer component private, and expose public type-bound procedures to increment and read it. Print `Initial = 0`, call the increment procedure twice, and print `After two increments = 2`. Try accessing the private component from the program and check that compilation fails, then remove that line. [Worked solution](counter_api.f90)

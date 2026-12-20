# Newline rules

Use semantic newlines.

# Latex generation

When asked to generate latex, unless otherwise specified, create a file that does not include any imports, definitions, etc --- i.e. only problem statements (assume that the header will be included separately).
In latex, use `a \nekratno b` command to say "a is not divisible by b". 
If there are some comments to the problem (via an explicit parameter or via a plain typst comment), include them as comments in the resulted tex.
By default, create file as a neighbor in filesystem of the base typst file.
By default, name it `<theme>-yyyy-mm-dd.tex`.
Keep the subproblems denoted in the same way they are in the original file (i.e. if they are denoted `a)`, `b)`, etc, they should be named the same in latex).
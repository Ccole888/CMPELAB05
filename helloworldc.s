.LC0:
    .string "Hello World"
    subl $12, %esp
    pushl $.LC0
    call puts
    addl $16, %esp
# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1895. Largest Magic Square
    # int largestMagicSquare(int** grid, int gridSize, int* gridColSize)
    #
    # 从最大边长往下枚举，检查每个方块的行和、列和、两条对角线和是否全部相等。
    .text
    .globl largestMagicSquare
largestMagicSquare:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    subq $48, %rsp
    movq %rdi, %rbx  # grid
    movl %esi, %r12d  # rows
    movl (%rdx), %eax  # cols
    movl %eax, %r13d
    movl %r12d, %ebp
    cmpl %r13d, %ebp
    jle .LlargestMagicSquarekmax
    movl %r13d, %ebp
.LlargestMagicSquarekmax:
.LlargestMagicSquarekloop:
    cmpl $1, %ebp
    jl .LlargestMagicSquarenone
    xorl %r14d, %r14d  # i0
.LlargestMagicSquarei:
    movl %r12d, %eax
    subl %ebp, %eax
    cmpl %eax, %r14d
    jg .LlargestMagicSquareinext
    xorl %r15d, %r15d  # j0
.LlargestMagicSquarej:
    movl %r13d, %eax
    subl %ebp, %eax
    cmpl %eax, %r15d
    jg .LlargestMagicSquarejnext
    movl %r14d, %edi
    movl %r15d, %esi
    movl %ebp, %edx
    call check95
    testl %eax, %eax
    jz .LlargestMagicSquarejn
    movl %ebp, %eax
    jmp .LlargestMagicSquareret
.LlargestMagicSquarejn:
    incl %r15d
    jmp .LlargestMagicSquarej
.LlargestMagicSquarejnext:
    incl %r14d
    jmp .LlargestMagicSquarei
.LlargestMagicSquareinext:
    decl %ebp
    jmp .LlargestMagicSquarekloop
.LlargestMagicSquarenone:
    movl $1, %eax
.LlargestMagicSquareret:
    addq $48, %rsp
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # edi = i0, esi = j0, edx = k；全等返回 1。需要 rbx = grid
check95:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    subq $32, %rsp
    movl %edi, %r14d  # i0
    movl %esi, %r15d  # j0
    movl %edx, %ebp  # k
    # 第一行和作为目标
    movslq %r14d, %rax
    movq (%rbx,%rax,8), %rdx
    xorl %r9d, %r9d
    xorl %r10d, %r10d
.Lcheck95s1:
    cmpl %ebp, %r10d
    jge .Lcheck95s1d
    movl %r15d, %eax
    addl %r10d, %eax
    cdqe 
    addl (%rdx,%rax,4), %r9d
    incl %r10d
    jmp .Lcheck95s1
.Lcheck95s1d:
    # 其余行
    movl $1, %ecx
.Lcheck95r:
    cmpl %ebp, %ecx
    jge .Lcheck95rd
    movl %r14d, %eax
    addl %ecx, %eax
    cdqe 
    movq (%rbx,%rax,8), %rdx
    xorl %r10d, %r10d
    xorl %r11d, %r11d
.Lcheck95rs:
    cmpl %ebp, %r11d
    jge .Lcheck95rsd
    movl %r15d, %eax
    addl %r11d, %eax
    cdqe 
    addl (%rdx,%rax,4), %r10d
    incl %r11d
    jmp .Lcheck95rs
.Lcheck95rsd:
    cmpl %r9d, %r10d
    jne .Lcheck95bad
    incl %ecx
    jmp .Lcheck95r
.Lcheck95rd:
    # 列和
    xorl %ecx, %ecx
.Lcheck95c:
    cmpl %ebp, %ecx
    jge .Lcheck95cd
    xorl %r10d, %r10d
    xorl %r11d, %r11d
.Lcheck95cs:
    cmpl %ebp, %r11d
    jge .Lcheck95csd
    movl %r14d, %eax
    addl %r11d, %eax
    cdqe 
    movq (%rbx,%rax,8), %rdx
    movl %r15d, %eax
    addl %ecx, %eax
    cdqe 
    addl (%rdx,%rax,4), %r10d
    incl %r11d
    jmp .Lcheck95cs
.Lcheck95csd:
    cmpl %r9d, %r10d
    jne .Lcheck95bad
    incl %ecx
    jmp .Lcheck95c
.Lcheck95cd:
    # 主对角线
    xorl %r10d, %r10d
    xorl %r11d, %r11d
.Lcheck95dg1:
    cmpl %ebp, %r11d
    jge .Lcheck95dg1d
    movl %r14d, %eax
    addl %r11d, %eax
    cdqe 
    movq (%rbx,%rax,8), %rdx
    movl %r15d, %eax
    addl %r11d, %eax
    cdqe 
    addl (%rdx,%rax,4), %r10d
    incl %r11d
    jmp .Lcheck95dg1
.Lcheck95dg1d:
    cmpl %r9d, %r10d
    jne .Lcheck95bad
    # 副对角线
    xorl %r10d, %r10d
    xorl %r11d, %r11d
.Lcheck95dg2:
    cmpl %ebp, %r11d
    jge .Lcheck95dg2d
    movl %r14d, %eax
    addl %r11d, %eax
    cdqe 
    movq (%rbx,%rax,8), %rdx
    movl %r15d, %eax
    addl %ebp, %eax
    subl %r11d, %eax
    decl %eax
    cdqe 
    addl (%rdx,%rax,4), %r10d
    incl %r11d
    jmp .Lcheck95dg2
.Lcheck95dg2d:
    cmpl %r9d, %r10d
    jne .Lcheck95bad
    movl $1, %eax
    jmp .Lcheck95ret
.Lcheck95bad:
    xorl %eax, %eax
.Lcheck95ret:
    addq $32, %rsp
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


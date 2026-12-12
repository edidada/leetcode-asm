# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2545. Sort the Students by Their Kth Score
    # int **sortTheStudents(int **score, int scoreSize, int *scoreColSize, int k,
    #                       int *returnSize, int **returnColumnSizes)
    # 按第 k 列分数降序排列行，直接对行指针做插入排序。
    #
    # System V AMD64 ABI: rdi = score, esi = m, rdx = colSize, ecx = k,
    #                     r8 = returnSize, r9 = returnColumnSizes
    .equ MMAX, 500
    .bss
    .balign 8
st_rows:
    .zero 500 * 8
st_cols:
    .zero 1 * 8
    .text
    .globl sortTheStudents
sortTheStudents:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # score
    movl %esi, %r13d  # m
    movl %ecx, %r14d  # k
    movq %r8, %r15  # returnSize
    movq %r9, %rbx  # returnColumnSizes
    movq %rdx, st_cols(%rip)  # 保存 colSize
    leaq st_rows(%rip), %rbp
    xorl %ecx, %ecx
.LsortTheStudentscopy:
    cmpl %r13d, %ecx
    jge .LsortTheStudentssortinit
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rdx
    movq %rdx, (%rbp,%rax,8)
    incl %ecx
    jmp .LsortTheStudentscopy
.LsortTheStudentssortinit:
    movl $1, %r8d  # i
.LsortTheStudentssortout:
    cmpl %r13d, %r8d
    jge .LsortTheStudentsdone
    movslq %r8d, %rax
    movq (%rbp,%rax,8), %r9  # 待插入行
    movslq %r14d, %rax
    movl (%r9,%rax,4), %r10d  # 该行第 k 列分数
    movl %r8d, %ecx
.LsortTheStudentsshift:
    testl %ecx, %ecx
    jle .LsortTheStudentsplace
    movslq %ecx, %rax
    movq -8(%rbp,%rax,8), %r11
    movslq %r14d, %rdx
    movl (%r11,%rdx,4), %edi
    cmpl %r10d, %edi
    jge .LsortTheStudentsplace
    movq %r11, (%rbp,%rax,8)
    decl %ecx
    jmp .LsortTheStudentsshift
.LsortTheStudentsplace:
    movslq %ecx, %rax
    movq %r9, (%rbp,%rax,8)
    incl %r8d
    jmp .LsortTheStudentssortout
.LsortTheStudentsdone:
    movl %r13d, (%r15)
    movq st_cols(%rip), %rax
    movq %rax, (%rbx)
    leaq st_rows(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


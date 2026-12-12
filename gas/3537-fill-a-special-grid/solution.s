# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3537. Fill a Special Grid
    # int **fillSpecialGrid(int N)
    # 递归四象限填充：右上角放最小的一段，其后依次右中、左下、左上，每段长度为 (size/2)^2。
    #
    # System V AMD64 ABI
    .bss
    .balign 16
fs_grid:
    .zero 1024 * 4
fs_rows:
    .zero 1024 * 8
    .text
    # rdi=buf  rsi=row  rdx=col  rcx=size  r8d=base  r9d=stride
fg_fill:
    cmpl $1, %ecx
    jne .Lfg_fillrec
    movl %esi, %eax
    imull %r9d, %eax
    addl %edx, %eax
    movl %r8d, (%rdi,%rax,4)
    ret
.Lfg_fillrec:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %ebp
    movl %edx, %r12d
    movl %ecx, %r13d
    movl %r8d, %r14d
    movl %r9d, %r15d
    shrl $1, %r13d
    # 右上角
    movq %rbx, %rdi
    movl %ebp, %esi
    movl %r12d, %edx
    addl %r13d, %edx
    movl %r13d, %ecx
    movl %r14d, %r8d
    movl %r15d, %r9d
    call fg_fill
    # 右下角
    movl %r13d, %eax
    imull %r13d, %eax
    movq %rbx, %rdi
    movl %ebp, %esi
    addl %r13d, %esi
    movl %r12d, %edx
    addl %r13d, %edx
    movl %r13d, %ecx
    movl %r14d, %r8d
    addl %eax, %r8d
    movl %r15d, %r9d
    call fg_fill
    # 左下角
    movl %r13d, %eax
    imull %r13d, %eax
    addl %eax, %eax
    movq %rbx, %rdi
    movl %ebp, %esi
    addl %r13d, %esi
    movl %r12d, %edx
    movl %r13d, %ecx
    movl %r14d, %r8d
    addl %eax, %r8d
    movl %r15d, %r9d
    call fg_fill
    # 左上角
    movl %r13d, %eax
    imull %r13d, %eax
    movl %eax, %edx
    addl %edx, %eax
    addl %edx, %eax
    movq %rbx, %rdi
    movl %ebp, %esi
    movl %r12d, %edx
    movl %r13d, %ecx
    movl %r14d, %r8d
    addl %eax, %r8d
    movl %r15d, %r9d
    call fg_fill
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .globl fillSpecialGrid
fillSpecialGrid:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    subq $8, %rsp
    movl %edi, %ebp
    movl $1, %ecx
.LfillSpecialGridsize:
    testl %ebp, %ebp
    jz .LfillSpecialGridsize_done
    shll $1, %ecx
    decl %ebp
    jmp .LfillSpecialGridsize
.LfillSpecialGridsize_done:
    movl %ecx, %r13d
    leaq fs_grid(%rip), %r12
    movq %r12, %rdi
    xorl %esi, %esi
    xorl %edx, %edx
    movl %r13d, %ecx
    xorl %r8d, %r8d
    movl %r13d, %r9d
    call fg_fill
    leaq fs_rows(%rip), %rbx
    xorl %eax, %eax
.LfillSpecialGridrows:
    cmpl %r13d, %eax
    jge .LfillSpecialGridrows_done
    movl %eax, %ecx
    imull %r13d, %ecx
    leaq (%r12,%rcx,4), %rdx
    movq %rdx, (%rbx,%rax,8)
    incl %eax
    jmp .LfillSpecialGridrows
.LfillSpecialGridrows_done:
    movq %rbx, %rax
    addq $8, %rsp
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


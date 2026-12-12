# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 944. Delete Columns to Make Sorted
    # int minDeletionSize(char** strs, int strsSize)
    #
    # 逐列检查相邻字符串是否非降序，出现逆序则该列必须删除。
    .text
    .globl minDeletionSize
minDeletionSize:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    # 列数 = strlen(strs[0])
    movq (%rbx), %rdi
    xorl %ecx, %ecx
.LminDeletionSizelen:
    cmpb $0, (%rdi,%rcx,1)
    je .LminDeletionSizelend
    incl %ecx
    jmp .LminDeletionSizelen
.LminDeletionSizelend:
    movl %ecx, %r13d  # 列数
    xorl %r14d, %r14d  # 删除列数
    xorl %r15d, %r15d  # 列
.LminDeletionSizecol:
    cmpl %r13d, %r15d
    jge .LminDeletionSizecold
    movl $1, %ebp  # 行
.LminDeletionSizerow:
    cmpl %r12d, %ebp
    jge .LminDeletionSizenextcol
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rsi
    movl %ebp, %eax
    decl %eax
    movslq %eax, %rax
    movq (%rbx,%rax,8), %rdi
    movslq %r15d, %rcx
    movb (%rsi,%rcx,1), %al
    cmpb (%rdi,%rcx,1), %al
    jae .LminDeletionSizeok
    incl %r14d
    jmp .LminDeletionSizenextcol
.LminDeletionSizeok:
    incl %ebp
    jmp .LminDeletionSizerow
.LminDeletionSizenextcol:
    incl %r15d
    jmp .LminDeletionSizecol
.LminDeletionSizecold:
    movl %r14d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


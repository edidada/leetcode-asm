# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1504. Count Submatrices With All Ones
    # int numSubmat(int** mat, int matSize, int* matColSize)
    #
    # 逐行累计每列的连续 1 高度，再对每行枚举左右端点累加最小高度。
    .bss
h1504:
    .zero 205 * 4
    .text
    .globl numSubmat
numSubmat:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rdx), %r13d  # 列数
    leaq h1504(%rip), %r14
    movl %r13d, %ecx
    xorl %eax, %eax
.LnumSubmatzh:
    testl %ecx, %ecx
    jz .LnumSubmatzhd
    decl %ecx
    movslq %ecx, %rdx
    movl %eax, (%r14,%rdx,4)
    jmp .LnumSubmatzh
.LnumSubmatzhd:
    xorl %r15d, %r15d  # 答案
    xorl %r8d, %r8d  # 行
.LnumSubmatrow:
    cmpl %r12d, %r8d
    jge .LnumSubmatrowd
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %rdx
    xorl %ecx, %ecx
.LnumSubmatup:
    cmpl %r13d, %ecx
    jge .LnumSubmatupd
    movslq %ecx, %rax
    movl (%rdx,%rax,4), %esi
    testl %esi, %esi
    jz .LnumSubmatclr
    incl (%r14,%rax,4)
    jmp .LnumSubmatupn
.LnumSubmatclr:
    movl $0, (%r14,%rax,4)
.LnumSubmatupn:
    incl %ecx
    jmp .LnumSubmatup
.LnumSubmatupd:
    xorl %ecx, %ecx  # 左端点
.LnumSubmatc1:
    cmpl %r13d, %ecx
    jge .LnumSubmatc1d
    movl $2147483647, %r9d  # 最小高度
    movl %ecx, %edx
.LnumSubmatc2:
    cmpl %r13d, %edx
    jge .LnumSubmatc2d
    movslq %edx, %rax
    movl (%r14,%rax,4), %eax
    cmpl %r9d, %eax
    jge .LnumSubmatc2n
    movl %eax, %r9d
.LnumSubmatc2n:
    testl %r9d, %r9d
    jz .LnumSubmatc2d
    addl %r9d, %r15d
    incl %edx
    jmp .LnumSubmatc2
.LnumSubmatc2d:
    incl %ecx
    jmp .LnumSubmatc1
.LnumSubmatc1d:
    incl %r8d
    jmp .LnumSubmatrow
.LnumSubmatrowd:
    movl %r15d, %eax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1765. Map of Highest Peak
    # int** highestPeak(int** isWater, int isWaterSize, int* isWaterColSize,
    #                   int* returnSize, int** returnColumnSizes)
    #
    # 多源 BFS：水域高度为 0，其余逐层 +1。
    .bss
dst65:
    .zero 1000000 * 4
que65:
    .zero 1000000 * 4
buf65:
    .zero 1000000 * 4
ptr65:
    .zero 1000 * 8
siz65:
    .zero 1000 * 4
hd65:
    .zero 1 * 4
tl65:
    .zero 1 * 4
nrow65:
    .zero 1 * 4
ncol65:
    .zero 1 * 4
    .text
    .globl highestPeak
highestPeak:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    subq $32, %rsp
    movq %rdi, %rbx  # isWater
    movl %esi, %r12d  # rows
    movl (%rdx), %eax  # cols
    movl %eax, %r13d
    movl %r12d, nrow65(%rip)
    movl %r13d, ncol65(%rip)
    movq %rcx, %r14  # returnSize
    movq %r8, %r15  # returnColumnSizes
    movl %r12d, (%r14)
    leaq siz65(%rip), %rax
    movq %rax, (%r15)
    xorl %ecx, %ecx
.LhighestPeaksz:
    cmpl %r12d, %ecx
    jge .LhighestPeakszd
    movslq %ecx, %rdx
    movl %r13d, (%rax,%rdx,4)
    incl %ecx
    jmp .LhighestPeaksz
.LhighestPeakszd:
    movl %r12d, %eax
    imull %r13d, %eax
    movl %eax, %ebp  # 总数
    leaq dst65(%rip), %r8
    xorl %ecx, %ecx
.LhighestPeakini:
    cmpl %ebp, %ecx
    jge .LhighestPeakinid
    movslq %ecx, %rdx
    movl $-1, (%r8,%rdx,4)
    incl %ecx
    jmp .LhighestPeakini
.LhighestPeakinid:
    leaq que65(%rip), %r9
    movl $0, hd65(%rip)
    movl $0, tl65(%rip)
    xorl %ecx, %ecx
.LhighestPeaki:
    cmpl %r12d, %ecx
    jge .LhighestPeakid
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx
    xorl %r11d, %r11d
.LhighestPeakj:
    cmpl %r13d, %r11d
    jge .LhighestPeakjd
    movslq %r11d, %rax
    movl (%rdx,%rax,4), %eax
    testl %eax, %eax
    jz .LhighestPeakjn
    movl %ecx, %eax
    imull %r13d, %eax
    addl %r11d, %eax
    cdqe 
    movl $0, (%r8,%rax,4)
    movl tl65(%rip), %edx
    movslq %edx, %rdx
    movl %eax, (%r9,%rdx,4)
    incl tl65(%rip)
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx
.LhighestPeakjn:
    incl %r11d
    jmp .LhighestPeakj
.LhighestPeakjd:
    incl %ecx
    jmp .LhighestPeaki
.LhighestPeakid:
.LhighestPeakbfs:
    movl hd65(%rip), %eax
    cmpl tl65(%rip), %eax
    jge .LhighestPeakbfsd
    cdqe 
    leaq que65(%rip), %r9
    movl (%r9,%rax,4), %eax
    incl hd65(%rip)
    xorl %edx, %edx
    divl %r13d  # eax = r, edx = c
    movl %eax, (%rsp)  # r
    movl %edx, 8(%rsp)  # c
    imull %r13d, %eax
    addl %edx, %eax
    cdqe 
    leaq dst65(%rip), %r8
    movl (%r8,%rax,4), %ecx
    incl %ecx
    movl %ecx, 16(%rsp)  # nd
    movl (%rsp), %edi
    decl %edi
    movl 8(%rsp), %esi
    movl 16(%rsp), %edx
    call try65
    movl (%rsp), %edi
    incl %edi
    movl 8(%rsp), %esi
    movl 16(%rsp), %edx
    call try65
    movl (%rsp), %edi
    movl 8(%rsp), %esi
    decl %esi
    movl 16(%rsp), %edx
    call try65
    movl (%rsp), %edi
    movl 8(%rsp), %esi
    incl %esi
    movl 16(%rsp), %edx
    call try65
    jmp .LhighestPeakbfs
.LhighestPeakbfsd:
    # 输出
    leaq buf65(%rip), %r8
    leaq dst65(%rip), %r9
    xorl %ecx, %ecx
.LhighestPeakcp:
    cmpl %ebp, %ecx
    jge .LhighestPeakcpd
    movslq %ecx, %rax
    movl (%r9,%rax,4), %edx
    movl %edx, (%r8,%rax,4)
    incl %ecx
    jmp .LhighestPeakcp
.LhighestPeakcpd:
    leaq ptr65(%rip), %r9
    xorl %ecx, %ecx
.LhighestPeakptr:
    cmpl %r12d, %ecx
    jge .LhighestPeakptrd
    movl %ecx, %eax
    imull %r13d, %eax
    cdqe 
    leaq (%r8,%rax,4), %rdx
    movslq %ecx, %rax
    movq %rdx, (%r9,%rax,8)
    incl %ecx
    jmp .LhighestPeakptr
.LhighestPeakptrd:
    leaq ptr65(%rip), %rax
    addq $32, %rsp
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # edi = 行，esi = 列，edx = 新高度
try65:
    cmpl $0, %edi
    jl .Ltry65out
    cmpl nrow65(%rip), %edi
    jge .Ltry65out
    cmpl $0, %esi
    jl .Ltry65out
    cmpl ncol65(%rip), %esi
    jge .Ltry65out
    movl %edi, %eax
    imull ncol65(%rip), %eax
    addl %esi, %eax
    cdqe 
    leaq dst65(%rip), %r8
    cmpl $-1, (%r8,%rax,4)
    jne .Ltry65out
    movl %edx, (%r8,%rax,4)
    movl tl65(%rip), %ecx
    movslq %ecx, %rcx
    leaq que65(%rip), %r9
    movl %eax, (%r9,%rcx,4)
    incl tl65(%rip)
.Ltry65out:
    ret
    .section .note.GNU-stack,"",@progbits


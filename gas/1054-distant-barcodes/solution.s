# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1054. Distant Barcodes
    # int* rearrangeBarcodes(int* barcodes, int barcodesSize, int* returnSize)
    #
    # 统计出现次数后按次数降序排开，然后先填偶数位、再填奇数位。
    # 最多次数的元素被均匀摊在两个位置间隔上，因此不会相邻重复。
    .bss
    .balign 4
db_cnt:
    .zero 10002 * 4
db_val:
    .zero 10002 * 4
db_num:
    .zero 10002 * 4
    .text
    .globl rearrangeBarcodes
rearrangeBarcodes:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, (%rsp)
    leaq db_cnt(%rip), %rdi
    xorl %eax, %eax
    movl $10001, %ecx
    rep stosl
    leaq db_cnt(%rip), %r10
    xorl %ecx, %ecx
.LrearrangeBarcodescn:
    cmpl %r12d, %ecx
    jge .LrearrangeBarcodescnd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movslq %edx, %rdx
    incl (%r10,%rdx,4)
    incl %ecx
    jmp .LrearrangeBarcodescn
.LrearrangeBarcodescnd:
    leaq db_val(%rip), %r13
    leaq db_num(%rip), %r14
    xorl %r15d, %r15d
    xorl %ecx, %ecx
.LrearrangeBarcodesdist:
    cmpl $10001, %ecx
    jge .LrearrangeBarcodesdistd
    movslq %ecx, %rax
    movl (%r10,%rax,4), %edx
    testl %edx, %edx
    jz .LrearrangeBarcodesdn
    movslq %r15d, %rax
    movl %ecx, (%r13,%rax,4)
    movl %edx, (%r14,%rax,4)
    incl %r15d
.LrearrangeBarcodesdn:
    incl %ecx
    jmp .LrearrangeBarcodesdist
.LrearrangeBarcodesdistd:
    movl $1, %r8d
.LrearrangeBarcodess:
    cmpl %r15d, %r8d
    jge .LrearrangeBarcodessd
    movslq %r8d, %rax
    movl (%r13,%rax,4), %r9d
    movl (%r14,%rax,4), %r10d
    movl %r8d, %ecx
    decl %ecx
.LrearrangeBarcodessi:
    testl %ecx, %ecx
    js .LrearrangeBarcodessip
    movslq %ecx, %rax
    movl (%r14,%rax,4), %edx
    cmpl %r10d, %edx
    jle .LrearrangeBarcodessip
    movl %edx, 4(%r14,%rax,4)
    movl (%r13,%rax,4), %edx
    movl %edx, 4(%r13,%rax,4)
    decl %ecx
    jmp .LrearrangeBarcodessi
.LrearrangeBarcodessip:
    incl %ecx
    movslq %ecx, %rcx
    movl %r10d, (%r14,%rcx,4)
    movl %r9d, (%r13,%rcx,4)
    incl %r8d
    jmp .LrearrangeBarcodess
.LrearrangeBarcodessd:
    movslq %r12d, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, %rbx
    xorl %ebp, %ebp
    xorl %r8d, %r8d
.LrearrangeBarcodesg:
    cmpl %r15d, %r8d
    jge .LrearrangeBarcodesgd
    movslq %r8d, %rax
    movl (%r13,%rax,4), %r9d
    movl (%r14,%rax,4), %r10d
.LrearrangeBarcodest:
    testl %r10d, %r10d
    jle .LrearrangeBarcodestn
    movslq %ebp, %rax
    movl %r9d, (%rbx,%rax,4)
    addl $2, %ebp
    cmpl %r12d, %ebp
    jl .LrearrangeBarcodestk
    movl $1, %ebp
.LrearrangeBarcodestk:
    decl %r10d
    jmp .LrearrangeBarcodest
.LrearrangeBarcodestn:
    incl %r8d
    jmp .LrearrangeBarcodesg
.LrearrangeBarcodesgd:
    movq (%rsp), %rcx
    movl %r12d, (%rcx)
    movq %rbx, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


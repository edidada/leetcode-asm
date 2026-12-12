# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2363. Merge Similar Items
    # int **mergeSimilarItems(int **items1, int items1Size, int *items1ColSize,
    #                         int **items2, int items2Size, int *items2ColSize,
    #                         int *returnSize, int **returnColumnSizes)
    # 值域很小（<= 1000），用按值索引的累加数组和存在标记，最后按值升序输出 [value, weightSum]。
    #
    # System V AMD64 ABI: rdi = items1, esi = n1, rdx = col1, rcx = items2, r8d = n2, r9 = col2,
    #                     [rsp+8] = returnSize, [rsp+16] = returnColumnSizes
    .equ VMAX, 1001
    .bss
    .balign 16
mi_sum:
    .zero 1001 * 4
mi_flag:
    .zero 1001 * 4
mi_rows:
    .zero VMAX*2 * 4
mi_ptrs:
    .zero 1001 * 8
mi_cols:
    .zero 1001 * 4
    .text
    .globl mergeSimilarItems
mergeSimilarItems:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # items1
    movl %esi, %r13d  # n1
    movq %rcx, %r14  # items2
    movl %r8d, %r15d  # n2
    movq 56(%rsp), %rbx  # returnSize
    movq 64(%rsp), %rbp  # returnColumnSizes
    leaq mi_sum(%rip), %rdi
    leaq mi_flag(%rip), %rsi
    xorl %ecx, %ecx
.LmergeSimilarItemsclear:
    cmpl $1001, %ecx
    jge .LmergeSimilarItemsscan1
    movl $0, (%rdi,%rcx,4)
    movl $0, (%rsi,%rcx,4)
    incl %ecx
    jmp .LmergeSimilarItemsclear
.LmergeSimilarItemsscan1:
    xorl %ecx, %ecx
.LmergeSimilarItemsl1:
    cmpl %r13d, %ecx
    jge .LmergeSimilarItemsscan2
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rdx
    movl (%rdx), %r8d  # value
    movl 4(%rdx), %r9d  # weight
    movslq %r8d, %rdx
    addl %r9d, (%rdi,%rdx,4)
    movl $1, (%rsi,%rdx,4)
    incl %ecx
    jmp .LmergeSimilarItemsl1
.LmergeSimilarItemsscan2:
    xorl %ecx, %ecx
.LmergeSimilarItemsl2:
    cmpl %r15d, %ecx
    jge .LmergeSimilarItemsbuild
    movslq %ecx, %rax
    movq (%r14,%rax,8), %rdx
    movl (%rdx), %r8d
    movl 4(%rdx), %r9d
    movslq %r8d, %rdx
    addl %r9d, (%rdi,%rdx,4)
    movl $1, (%rsi,%rdx,4)
    incl %ecx
    jmp .LmergeSimilarItemsl2
.LmergeSimilarItemsbuild:
    leaq mi_rows(%rip), %r8
    leaq mi_ptrs(%rip), %r9
    leaq mi_cols(%rip), %r10
    xorl %r11d, %r11d  # 输出个数
    movl $1, %ecx  # 值
.LmergeSimilarItemsbloop:
    cmpl $1000, %ecx
    jg .LmergeSimilarItemsdone
    movslq %ecx, %rax
    cmpl $0, (%rsi,%rax,4)
    je .LmergeSimilarItemsnextv
    movslq %r11d, %rax
    shlq $3, %rax  # 每行 2 个 int
    leaq (%r8,%rax,1), %rdx
    movl %ecx, (%rdx)
    movl (%rdi,%rcx,4), %eax
    movl %eax, 4(%rdx)
    movslq %r11d, %rax
    movq %rdx, (%r9,%rax,8)
    movl $2, (%r10,%rax,4)
    incl %r11d
.LmergeSimilarItemsnextv:
    incl %ecx
    jmp .LmergeSimilarItemsbloop
.LmergeSimilarItemsdone:
    movl %r11d, (%rbx)
    movq %r10, (%rbp)
    movq %r9, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


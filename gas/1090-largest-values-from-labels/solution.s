# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1090. Largest Values From Labels
    # int largestValsFromLabels(int* values, int valuesSize, int* labels,
    #                           int labelsSize, int numWanted, int useLimit)
    #
    # 按数值从大到小贪心：能拿就拿，只要该标签还没超过 useLimit，且总数没到 numWanted。
    # 值域只有 0..20000，用桶 + 链表把下标按值分好组，避免 O(n log n) 排序。
    .bss
    .balign 4
lv_head:
    .zero 20001 * 4
lv_next:
    .zero 20004 * 4
lv_used:
    .zero 20001 * 4
    .text
    .globl largestValsFromLabels
largestValsFromLabels:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    movl %ecx, (%rsp)
    movl %r8d, 8(%rsp)
    movl %r9d, 16(%rsp)
    leaq lv_head(%rip), %rdi
    movl $-1, %eax
    movl $20001, %ecx
    rep stosl
    leaq lv_used(%rip), %rdi
    xorl %eax, %eax
    movl $20001, %ecx
    rep stosl
    leaq lv_head(%rip), %r14
    leaq lv_next(%rip), %r15
    leaq lv_used(%rip), %rsi
    xorl %ecx, %ecx
.LlargestValsFromLabelsbk:
    cmpl %r12d, %ecx
    jge .LlargestValsFromLabelsbkd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movslq %edx, %rdx
    movl (%r14,%rdx,4), %eax
    movl %eax, (%r15,%rcx,4)
    movl %ecx, (%r14,%rdx,4)
    incl %ecx
    jmp .LlargestValsFromLabelsbk
.LlargestValsFromLabelsbkd:
    xorl %ebp, %ebp
    xorl %r10d, %r10d
    movl $20000, %r11d
.LlargestValsFromLabelsf:
    testl %r11d, %r11d
    js .LlargestValsFromLabelsfd
    cmpl 8(%rsp), %r10d
    jge .LlargestValsFromLabelsfd
    movslq %r11d, %rax
    movl (%r14,%rax,4), %ecx
.LlargestValsFromLabelsit:
    cmpl $-1, %ecx
    je .LlargestValsFromLabelsitd
    cmpl 8(%rsp), %r10d
    jge .LlargestValsFromLabelsfd
    movslq %ecx, %rax
    movl (%r13,%rax,4), %edx
    movslq %edx, %rdx
    movl 16(%rsp), %r8d
    cmpl %r8d, (%rsi,%rdx,4)
    jge .LlargestValsFromLabelssk
    incl (%rsi,%rdx,4)
    addl (%rbx,%rax,4), %ebp
    incl %r10d
.LlargestValsFromLabelssk:
    movslq %ecx, %rax
    movl (%r15,%rax,4), %ecx
    jmp .LlargestValsFromLabelsit
.LlargestValsFromLabelsitd:
    decl %r11d
    jmp .LlargestValsFromLabelsf
.LlargestValsFromLabelsfd:
    movl %ebp, %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


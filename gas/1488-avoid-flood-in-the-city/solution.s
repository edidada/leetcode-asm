# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1488. Avoid Flood in The City
    # int* avoidFlood(int* rains, int rainsSize, int* returnSize)
    #
    # 并查集记录"下一个可用的晴天"，哈希表记录每个湖上次下雨的日子。
    .bss
parent88:
    .zero 100010 * 4
ans88:
    .zero 100010 * 4
hk88:
    .zero 131072 * 4
hv88:
    .zero 131072 * 4
    .text
    # edi = 位置 -> eax = 下一个可用位置
find88:
    leaq parent88(%rip), %r11
    movl %edi, %eax
.Lfind88l:
    movslq %eax, %rdx
    movl (%r11,%rdx,4), %ecx
    cmpl %eax, %ecx
    je .Lfind88d
    movslq %ecx, %r8
    movl (%r11,%r8,4), %r9d
    movl %r9d, (%r11,%rdx,4)
    movl %r9d, %eax
    jmp .Lfind88l
.Lfind88d:
    ret
    .globl avoidFlood
avoidFlood:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, (%rsp)
    leaq parent88(%rip), %r14
    leaq ans88(%rip), %r15
    leaq hk88(%rip), %rdi
    xorl %eax, %eax
    movl $131072, %ecx
    rep stosl
    leaq hv88(%rip), %rdi
    movl $131072, %ecx
    rep stosl
    xorl %ecx, %ecx
.LavoidFloodini:
    cmpl %r12d, %ecx
    jge .LavoidFloodinid
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    testl %edx, %edx
    jnz .LavoidFloodrain
    movl %ecx, (%r14,%rax,4)
    movl $1, (%r15,%rax,4)
    jmp .LavoidFloodinin
.LavoidFloodrain:
    leal 1(%ecx), %esi
    movl %esi, (%r14,%rax,4)
    movl $-1, (%r15,%rax,4)
.LavoidFloodinin:
    incl %ecx
    jmp .LavoidFloodini
.LavoidFloodinid:
    movslq %r12d, %rax
    movl %r12d, (%r14,%rax,4)
    leaq hk88(%rip), %r10
    leaq hv88(%rip), %r13
    movl $0, 8(%rsp)
.LavoidFlooddl:
    movl 8(%rsp), %ecx
    cmpl %r12d, %ecx
    jge .LavoidFlooddld
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    testl %edx, %edx
    jz .LavoidFloodnx
    movl %edx, 16(%rsp)  # x
    movl %edx, %eax
    imull $-1640531527, %eax, %eax
    shrl $3, %eax
    andl $131071, %eax
.LavoidFloodhl:
    movslq %eax, %rsi
    movl (%r10,%rsi,4), %edi
    testl %edi, %edi
    jz .LavoidFloodhnew
    cmpl 16(%rsp), %edi
    je .LavoidFloodhfound
    incl %eax
    andl $131071, %eax
    jmp .LavoidFloodhl
.LavoidFloodhnew:
    movl 16(%rsp), %edx
    movl %edx, (%r10,%rsi,4)
    movl 8(%rsp), %ecx
    movl %ecx, (%r13,%rsi,4)
    jmp .LavoidFloodnx
.LavoidFloodhfound:
    movq %rsi, 32(%rsp)
    movl (%r13,%rsi,4), %edi
    incl %edi
    call find88
    movl 8(%rsp), %ecx
    cmpl %ecx, %eax
    jge .LavoidFloodfail
    movq %rax, 24(%rsp)
    movslq %eax, %rdx
    movl 16(%rsp), %esi
    movl %esi, (%r15,%rdx,4)
    movl %eax, %edi
    incl %edi
    call find88
    movq 24(%rsp), %rdx
    movl %eax, (%r14,%rdx,4)
    movq 32(%rsp), %rsi
    movl 8(%rsp), %ecx
    movl %ecx, (%r13,%rsi,4)
.LavoidFloodnx:
    incl 8(%rsp)
    jmp .LavoidFlooddl
.LavoidFlooddld:
    movq (%rsp), %rax
    movl %r12d, (%rax)
    movq %r15, %rax
    jmp .LavoidFloodret
.LavoidFloodfail:
    movq (%rsp), %rax
    movl $0, (%rax)
    movq %r15, %rax
.LavoidFloodret:
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


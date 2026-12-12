# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3305. Count of Substrings Containing Every Vowel and K Consonants I
    # long long countOfSubstrings(char *word, int k)
    # 答案 = atMost(k) - atMost(k-1)，其中 atMost(t) 统计
    # “包含全部 5 个元音且辅音数不超过 t” 的子串数量。
    #
    # System V AMD64 ABI: rdi = word, esi = k, 返回值 rax
    .section .rodata
    .balign 1
vowel_map3305:
    .fill 97, 1, 255
    .byte 0
    .fill 3, 1, 255
    .byte 1
    .fill 3, 1, 255
    .byte 2
    .fill 5, 1, 255
    .byte 3
    .fill 5, 1, 255
    .byte 4
    .fill 138, 1, 255
    .text
    .globl countOfSubstrings
countOfSubstrings:
    pushq %rbx
    pushq %r12
    movl %esi, %r12d  # k
    call t3305_atmost
    movq %rax, %rbx
    movl %r12d, %esi
    decl %esi
    call t3305_atmost
    subq %rax, %rbx
    movq %rbx, %rax
    popq %r12
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # t3305_atmost: 统计元音齐全且辅音数 <= k 的子串数
    #   rdi = word, esi = k, 返回值 rax
    # 维护窗口 [l, r]，last[v] 为元音 v 最后出现的位置。
    # 合法左端点区间为 [l, min(last)]。
    # ---------------------------------------------------------------
t3305_atmost:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp  # last[5]
    testl %esi, %esi
    js .Lt3305_atmostzero
    leaq vowel_map3305(%rip), %r8
    movl $-1, (%rsp)
    movl $-1, 4(%rsp)
    movl $-1, 8(%rsp)
    movl $-1, 12(%rsp)
    movl $-1, 16(%rsp)
    xorl %r12d, %r12d  # l
    xorl %r13d, %r13d  # 窗口内辅音数
    xorl %r14d, %r14d  # r
    xorl %r15d, %r15d  # 答案
.Lt3305_atmostchar:
    movzbl (%rdi,%r14,1), %eax
    testl %eax, %eax
    jz .Lt3305_atmostdone
    movzbl (%r8,%rax,1), %ecx
    cmpl $255, %ecx
    jne .Lt3305_atmostvowel
    incl %r13d
    jmp .Lt3305_atmostafter
.Lt3305_atmostvowel:
    movl %r14d, (%rsp,%rcx,4)
.Lt3305_atmostafter:
.Lt3305_atmostshrink:
    cmpl %esi, %r13d
    jle .Lt3305_atmostcount
    movzbl (%rdi,%r12,1), %eax
    movzbl (%r8,%rax,1), %ecx
    cmpl $255, %ecx
    jne .Lt3305_atmostshrink_vowel
    decl %r13d
.Lt3305_atmostshrink_vowel:
    incl %r12d
    jmp .Lt3305_atmostshrink
.Lt3305_atmostcount:
    movl (%rsp), %eax
    cmpl %eax, 4(%rsp)
    cmovll 4(%rsp), %eax
    cmpl %eax, 8(%rsp)
    cmovll 8(%rsp), %eax
    cmpl %eax, 12(%rsp)
    cmovll 12(%rsp), %eax
    cmpl %eax, 16(%rsp)
    cmovll 16(%rsp), %eax
    cmpl %r12d, %eax
    jl .Lt3305_atmostnext  # 还有元音没出现
    subl %r12d, %eax
    incl %eax
    addq %rax, %r15
.Lt3305_atmostnext:
    incl %r14d
    jmp .Lt3305_atmostchar
.Lt3305_atmostdone:
    movq %r15, %rax
    jmp .Lt3305_atmostret
.Lt3305_atmostzero:
    xorl %eax, %eax
.Lt3305_atmostret:
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


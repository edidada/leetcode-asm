# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3325. Count Substrings With K-Frequency Characters I
    # int numberOfSubstrings(char *s, int k)
    # 答案 = 全部子串数 - “每个字符出现次数都 < k” 的子串数。
    # 后者用滑动窗口：不断右移右端点，必要时左移左端点。
    #
    # System V AMD64 ABI: rdi = s, esi = k, 返回值 eax
    .bss
    .balign 4
t3325_cnt:
    .zero 26 * 4
    .text
    .globl numberOfSubstrings
numberOfSubstrings:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    xorl %r13d, %r13d  # n
.LnumberOfSubstringslen:
    cmpb $0, (%r12,%r13,1)
    je .LnumberOfSubstringslen_done
    incl %r13d
    jmp .LnumberOfSubstringslen
.LnumberOfSubstringslen_done:
    # total = n * (n + 1) / 2
    movq %r13, %rax
    imulq %r13, %rax
    addq %r13, %rax
    shrq $1, %rax
    movq %rax, %r14
    testl %esi, %esi
    jle .LnumberOfSubstringsall  # k <= 0 时所有子串都满足
    leaq t3325_cnt(%rip), %rdi
    xorl %eax, %eax
    movl $26, %ecx
    rep stosl
    leaq t3325_cnt(%rip), %r8
    xorl %r9d, %r9d  # l
    xorl %r10d, %r10d  # r
    xorl %r11d, %r11d  # 所有字符频率都 < k 的子串数
.LnumberOfSubstringsrloop:
    cmpl %r13d, %r10d
    jge .LnumberOfSubstringsfin
    movzbl (%r12,%r10,1), %eax
    subl $97, %eax
    incl (%r8,%rax,4)
    movl (%r8,%rax,4), %ecx
    cmpl %esi, %ecx
    jl .LnumberOfSubstringsaddcnt
.LnumberOfSubstringsshrink:
    movzbl (%r12,%r9,1), %edx
    subl $97, %edx
    decl (%r8,%rdx,4)
    incl %r9d
    movl (%r8,%rax,4), %ecx
    cmpl %esi, %ecx
    jge .LnumberOfSubstringsshrink
.LnumberOfSubstringsaddcnt:
    movl %r10d, %ecx
    subl %r9d, %ecx
    incl %ecx
    addq %rcx, %r11
    incl %r10d
    jmp .LnumberOfSubstringsrloop
.LnumberOfSubstringsfin:
    subq %r11, %r14
    movq %r14, %rax
    jmp .LnumberOfSubstringsret
.LnumberOfSubstringsall:
    movq %r14, %rax
.LnumberOfSubstringsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


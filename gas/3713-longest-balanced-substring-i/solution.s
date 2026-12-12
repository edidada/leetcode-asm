# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3713. Longest Balanced Substring I
    # int longestBalanced(char *s)
    # n <= 1000，枚举所有子串，用 26 个计数器判断「每个出现的字符次数相同」。
    #
    # System V AMD64 ABI: rdi = s，长度在函数内部由 strlen 求出
    .bss
    .balign 4
letters:
    .zero 26 * 4
    .text
    .globl longestBalanced
longestBalanced:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # s
    xorl %r13d, %r13d  # n
.LlongestBalancedlen:
    cmpb $0, (%r12,%r13,1)
    je .LlongestBalancedlen_done
    incl %r13d
    jmp .LlongestBalancedlen
.LlongestBalancedlen_done:
    leaq letters(%rip), %r11
    xorl %r10d, %r10d  # best
    xorl %ebx, %ebx  # l
.LlongestBalancedloop_l:
    cmpl %r13d, %ebx
    jge .LlongestBalanceddone
    xorl %ecx, %ecx
.LlongestBalancedclr:
    cmpl $26, %ecx
    jge .LlongestBalancedstart_r
    movl $0, (%r11,%rcx,4)
    incl %ecx
    jmp .LlongestBalancedclr
.LlongestBalancedstart_r:
    movl %ebx, %r14d  # r
.LlongestBalancedrloop:
    cmpl %r13d, %r14d
    jge .LlongestBalancednext_l
    movzbl (%r12,%r14,1), %eax
    subl $97, %eax
    cdqe 
    incl (%r11,%rax,4)
    xorl %r8d, %r8d  # min
    xorl %r9d, %r9d  # max
    xorl %edx, %edx
    xorl %edi, %edi  # 是否已见到非零计数
.LlongestBalancedchk:
    cmpl $26, %edx
    jge .LlongestBalancedchk_done
    movl (%r11,%rdx,4), %eax
    testl %eax, %eax
    jz .LlongestBalancedchk_next
    testl %edi, %edi
    jnz .LlongestBalancedhave
    movl %eax, %r8d
    movl %eax, %r9d
    movl $1, %edi
    jmp .LlongestBalancedchk_next
.LlongestBalancedhave:
    cmpl %r8d, %eax
    jge .LlongestBalancedno_min
    movl %eax, %r8d
.LlongestBalancedno_min:
    cmpl %r9d, %eax
    jle .LlongestBalancedchk_next
    movl %eax, %r9d
.LlongestBalancedchk_next:
    incl %edx
    jmp .LlongestBalancedchk
.LlongestBalancedchk_done:
    cmpl %r9d, %r8d
    jne .LlongestBalancedr_next
    movl %r14d, %eax
    subl %ebx, %eax
    incl %eax
    cmpl %r10d, %eax
    jle .LlongestBalancedr_next
    movl %eax, %r10d
.LlongestBalancedr_next:
    incl %r14d
    jmp .LlongestBalancedrloop
.LlongestBalancednext_l:
    incl %ebx
    jmp .LlongestBalancedloop_l
.LlongestBalanceddone:
    movl %r10d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


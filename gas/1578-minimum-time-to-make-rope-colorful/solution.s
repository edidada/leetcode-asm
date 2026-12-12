# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1578. Minimum Time to Make Rope Colorful
    # int minCost(char* colors, int* neededTime, int neededTimeSize)
    #
    # 每段同色气球里，除耗时最大的那个外都要移除。
    .text
    .globl minCost
minCost:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx  # colors
    movq %rsi, %r12  # times
    movl %edx, %r8d  # n
    xorl %r9d, %r9d  # 答案
    xorl %ecx, %ecx
.LminCostl:
    cmpl %r8d, %ecx
    jge .LminCostdn
    movslq %ecx, %rax
    movzbl (%rbx,%rax,1), %r10d  # 当前颜色
    xorl %r11d, %r11d  # 段内总和
    xorl %edx, %edx  # 段内最大
.LminCostrun:
    cmpl %r8d, %ecx
    jge .LminCostrund
    movslq %ecx, %rax
    movzbl (%rbx,%rax,1), %esi
    cmpl %r10d, %esi
    jne .LminCostrund
    movl (%r12,%rax,4), %esi
    addl %esi, %r11d
    cmpl %edx, %esi
    jle .LminCostnom
    movl %esi, %edx
.LminCostnom:
    incl %ecx
    jmp .LminCostrun
.LminCostrund:
    subl %edx, %r11d
    addl %r11d, %r9d
    jmp .LminCostl
.LminCostdn:
    movl %r9d, %eax
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


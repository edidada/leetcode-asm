# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2222. Number of Ways to Select Buildings
    # long long numberOfWays(char* s)
    #
    # 枚举中间位置 i：010 型贡献「左侧 0 数 × 右侧 0 数」，101 型同理。
    .text
    .globl numberOfWays
numberOfWays:
    pushq %rbx
    xorl %r8d, %r8d  # n
    xorl %r9d, %r9d  # 总 0
    xorl %r10d, %r10d  # 总 1
.LnumberOfWaysscan:
    movzbl (%rdi,%r8,1), %eax
    testl %eax, %eax
    jz .LnumberOfWaysscand
    cmpl $48, %eax
    jne .LnumberOfWaysone
    incl %r9d
    jmp .LnumberOfWaysnx
.LnumberOfWaysone:
    incl %r10d
.LnumberOfWaysnx:
    incl %r8d
    jmp .LnumberOfWaysscan
.LnumberOfWaysscand:
    xorq %rax, %rax  # 答案
    xorl %ecx, %ecx  # 左侧 0
    xorl %edx, %edx  # 左侧 1
    xorl %esi, %esi  # i
.LnumberOfWaysloop:
    cmpl %r8d, %esi
    jge .LnumberOfWaysdone
    movslq %esi, %rbx
    movzbl (%rdi,%rbx,1), %ebx
    cmpl $48, %ebx
    jne .LnumberOfWaysis1
    # 中间为 0 → 101
    movl %r10d, %ebx
    subl %edx, %ebx  # 右侧 1
    movl %ebx, %ebx
    movl %edx, %r11d
    imulq %rbx, %r11
    addq %r11, %rax
    incl %ecx
    jmp .LnumberOfWaysnx2
.LnumberOfWaysis1:
    movl %r9d, %ebx
    subl %ecx, %ebx  # 右侧 0
    movl %ebx, %ebx
    movl %ecx, %r11d
    imulq %rbx, %r11
    addq %r11, %rax
    incl %edx
.LnumberOfWaysnx2:
    incl %esi
    jmp .LnumberOfWaysloop
.LnumberOfWaysdone:
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


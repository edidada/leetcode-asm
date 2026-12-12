# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4000. Largest Integer With Given Digit Sum
    # int largestInteger(int n, int s)
    # 位数不超过 n、数位和固定为 s：从高位开始尽量填 9，余量填在后面。
    #
    # System V AMD64 ABI: edi = n, esi = s
    .text
    .globl largestInteger
largestInteger:
    cmpl $0, %edi
    jge .LlargestIntegercheck
    movl $-1, %eax
    ret
.LlargestIntegercheck:
    movl %edi, %eax
    imull $9, %eax, %eax
    cmpl %eax, %esi
    jg .LlargestIntegernone
    testl %esi, %esi
    jnz .LlargestIntegerbuild
    xorl %eax, %eax  # 数位和为 0 时答案为 0
    ret
.LlargestIntegerbuild:
    xorl %eax, %eax  # 数值
    xorl %ecx, %ecx
.LlargestIntegerpos:
    cmpl %edi, %ecx
    jge .LlargestIntegerdone
    movl $9, %edx
    cmpl %edx, %esi
    jge .LlargestIntegertake
    movl %esi, %edx
.LlargestIntegertake:
    imull $10, %eax, %eax
    addl %edx, %eax
    subl %edx, %esi
    incl %ecx
    jmp .LlargestIntegerpos
.LlargestIntegerdone:
    ret
.LlargestIntegernone:
    movl $-1, %eax
    ret
    .section .note.GNU-stack,"",@progbits


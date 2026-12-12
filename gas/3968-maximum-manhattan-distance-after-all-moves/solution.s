# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3968. Maximum Manhattan Distance After All Moves
    # int maxDistance(char *moves)
    # 每个 '_' 都能独立补在任意方向上，所以最大曼哈顿距离 = |U-D| + |L-R| + '_' 的个数。
    #
    # System V AMD64 ABI: rdi = moves
    .text
    .globl maxDistance
maxDistance:
    xorl %r8d, %r8d  # U
    xorl %r9d, %r9d  # D
    xorl %r10d, %r10d  # L
    xorl %r11d, %r11d  # R
    xorl %ecx, %ecx  # _
.LmaxDistanceloop:
    movzbl (%rdi), %eax
    testl %eax, %eax
    jz .LmaxDistancedone
    cmpl $85, %eax
    je .LmaxDistanceu
    cmpl $68, %eax
    je .LmaxDistanced
    cmpl $76, %eax
    je .LmaxDistancel
    cmpl $82, %eax
    je .LmaxDistancer
    incl %ecx  # '_'
    jmp .LmaxDistancenext
.LmaxDistanceu:
    incl %r8d
    jmp .LmaxDistancenext
.LmaxDistanced:
    incl %r9d
    jmp .LmaxDistancenext
.LmaxDistancel:
    incl %r10d
    jmp .LmaxDistancenext
.LmaxDistancer:
    incl %r11d
.LmaxDistancenext:
    incq %rdi
    jmp .LmaxDistanceloop
.LmaxDistancedone:
    movl %r8d, %eax
    subl %r9d, %eax
    movl %eax, %edx
    negl %edx
    cmpl $0, %eax
    jge .LmaxDistancea1
    movl %edx, %eax
.LmaxDistancea1:
    movl %r10d, %edx
    subl %r11d, %edx
    movl %edx, %esi
    negl %esi
    cmpl $0, %edx
    jge .LmaxDistancea2
    movl %esi, %edx
.LmaxDistancea2:
    addl %edx, %eax
    addl %ecx, %eax
    ret
    .section .note.GNU-stack,"",@progbits


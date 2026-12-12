# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3001. Minimum Moves to Capture the Queen
    # int minMovesToCaptureTheQueen(int a, int b, int c, int d, int e, int f)
    #
    .text
    .globl minMovesToCaptureTheQueen
minMovesToCaptureTheQueen:
    cmpl %r8d, %edi
    jne .LminMovesToCaptureTheQueenrowchk
    cmpl %edi, %edx
    jne .LminMovesToCaptureTheQueenone
    movl %esi, %eax
    cmpl %r9d, %eax
    jle .LminMovesToCaptureTheQueenc1
    movl %r9d, %eax
.LminMovesToCaptureTheQueenc1:
    movl %esi, %r10d
    cmpl %r9d, %r10d
    jge .LminMovesToCaptureTheQueenc2
    movl %r9d, %r10d
.LminMovesToCaptureTheQueenc2:
    cmpl %eax, %ecx
    jle .LminMovesToCaptureTheQueenone
    cmpl %r10d, %ecx
    jge .LminMovesToCaptureTheQueenone
    jmp .LminMovesToCaptureTheQueenbishop
.LminMovesToCaptureTheQueenrowchk:
    cmpl %r9d, %esi
    jne .LminMovesToCaptureTheQueenbishop
    cmpl %esi, %edx
    jne .LminMovesToCaptureTheQueenone
    movl %edi, %eax
    cmpl %r8d, %eax
    jle .LminMovesToCaptureTheQueenr1
    movl %r8d, %eax
.LminMovesToCaptureTheQueenr1:
    movl %edi, %r10d
    cmpl %r8d, %r10d
    jge .LminMovesToCaptureTheQueenr2
    movl %r8d, %r10d
.LminMovesToCaptureTheQueenr2:
    cmpl %eax, %ecx
    jle .LminMovesToCaptureTheQueenone
    cmpl %r10d, %ecx
    jge .LminMovesToCaptureTheQueenone
.LminMovesToCaptureTheQueenbishop:
    movl %edx, %eax
    subl %r8d, %eax
    movl %eax, %r11d
    sarl $31, %r11d
    xorl %r11d, %eax
    subl %r11d, %eax
    movl %ecx, %r10d
    subl %r9d, %r10d
    movl %r10d, %r11d
    sarl $31, %r11d
    xorl %r11d, %r10d
    subl %r11d, %r10d
    cmpl %r10d, %eax
    jne .LminMovesToCaptureTheQueentwo
    movl %edi, %eax
    subl %r8d, %eax
    movl %eax, %r11d
    sarl $31, %r11d
    xorl %r11d, %eax
    subl %r11d, %eax
    movl %esi, %r10d
    subl %r9d, %r10d
    movl %r10d, %r11d
    sarl $31, %r11d
    xorl %r11d, %r10d
    subl %r11d, %r10d
    cmpl %r10d, %eax
    jne .LminMovesToCaptureTheQueenone
    movl %edx, %eax
    cmpl %r8d, %eax
    jle .LminMovesToCaptureTheQueenb1
    movl %r8d, %eax
.LminMovesToCaptureTheQueenb1:
    movl %edx, %r10d
    cmpl %r8d, %r10d
    jge .LminMovesToCaptureTheQueenb2
    movl %r8d, %r10d
.LminMovesToCaptureTheQueenb2:
    cmpl %eax, %edi
    jle .LminMovesToCaptureTheQueenone
    cmpl %r10d, %edi
    jge .LminMovesToCaptureTheQueenone
    jmp .LminMovesToCaptureTheQueentwo
.LminMovesToCaptureTheQueenone:
    movl $1, %eax
    ret
.LminMovesToCaptureTheQueentwo:
    movl $2, %eax
    ret
    .section .note.GNU-stack,"",@progbits


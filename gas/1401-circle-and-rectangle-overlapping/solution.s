# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1401. Circle and Rectangle Overlapping
    # bool checkOverlap(int radius, int xCenter, int yCenter, int x1, int y1, int x2, int y2)
    #
    # 圆心到矩形的最近距离 <= 半径即相交（全部用整数平方比较）。
    .text
    .globl checkOverlap
checkOverlap:
    # edi=r esi=cx edx=cy ecx=x1 r8d=y1 r9d=x2, [rsp+8]=y2
    movl %esi, %eax  # dx
    cmpl %ecx, %eax
    jl .LcheckOverlapdxlo
    cmpl %r9d, %eax
    jg .LcheckOverlapdxhi
    xorl %eax, %eax
    jmp .LcheckOverlapdy
.LcheckOverlapdxlo:
    subl %ecx, %eax
    jmp .LcheckOverlapdy
.LcheckOverlapdxhi:
    subl %r9d, %eax
.LcheckOverlapdy:
    movl %edx, %r10d  # dy
    movl 8(%rsp), %r11d
    cmpl %r8d, %r10d
    jl .LcheckOverlapdylo
    cmpl %r11d, %r10d
    jg .LcheckOverlapdyhi
    xorl %r10d, %r10d
    jmp .LcheckOverlapcmp
.LcheckOverlapdylo:
    subl %r8d, %r10d
    jmp .LcheckOverlapcmp
.LcheckOverlapdyhi:
    subl %r11d, %r10d
.LcheckOverlapcmp:
    imull %eax, %eax
    imull %r10d, %r10d
    addl %r10d, %eax
    imull %edi, %edi
    cmpl %edi, %eax
    jg .LcheckOverlapno
    movl $1, %eax
    ret
.LcheckOverlapno:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits


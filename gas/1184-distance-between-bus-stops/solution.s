# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1184. Distance Between Bus Stops
    # int distanceBetweenBusStops(int *distance, int distanceSize, int start, int destination)
    # 顺时针距离取 start->destination 之间的和，逆时针距离等于总和减去它，取较小者。
    #
    # System V AMD64 ABI: rdi = distance, esi = distanceSize, edx = start, ecx = destination
    .text
    .globl distanceBetweenBusStops
distanceBetweenBusStops:
    cmpl %ecx, %edx
    jle .LdistanceBetweenBusStopsordered
    xchgl %ecx, %edx
.LdistanceBetweenBusStopsordered:
    xorl %r8d, %r8d  # 总和
    xorl %r9d, %r9d  # 区间和
    xorl %eax, %eax
.LdistanceBetweenBusStopsloop:
    cmpl %esi, %eax
    jge .LdistanceBetweenBusStopsdone
    movslq %eax, %r10
    movl (%rdi,%r10,4), %r11d
    addl %r11d, %r8d
    cmpl %edx, %eax
    jl .LdistanceBetweenBusStopsnext
    cmpl %ecx, %eax
    jge .LdistanceBetweenBusStopsnext
    addl %r11d, %r9d
.LdistanceBetweenBusStopsnext:
    incl %eax
    jmp .LdistanceBetweenBusStopsloop
.LdistanceBetweenBusStopsdone:
    movl %r8d, %eax
    subl %r9d, %eax
    cmpl %r9d, %eax
    jge .LdistanceBetweenBusStopsret
    movl %eax, %r9d
.LdistanceBetweenBusStopsret:
    movl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits


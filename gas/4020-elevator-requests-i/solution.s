# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4020. Elevator Requests I
    # int elevatorRequests(int n, int *requests, int requestsSize)
    # 从 0 层出发，按顺序累加相邻请求之间的楼层差。
    #
    # System V AMD64 ABI: edi = n, rsi = requests, edx = requestsSize
    .text
    .globl elevatorRequests
elevatorRequests:
    xorl %r8d, %r8d  # 总时间
    xorl %r9d, %r9d  # 当前楼层
    xorl %ecx, %ecx
.LelevatorRequestsloop:
    cmpl %edx, %ecx
    jge .LelevatorRequestsdone
    movslq %ecx, %rax
    movl (%rsi,%rax,4), %eax  # 目标楼层
    movl %eax, %r10d
    subl %r9d, %r10d
    movl %r10d, %r11d
    negl %r11d
    cmpl $0, %r10d
    jge .LelevatorRequestspos
    movl %r11d, %r10d
.LelevatorRequestspos:
    addl %r10d, %r8d
    movl %eax, %r9d
    incl %ecx
    jmp .LelevatorRequestsloop
.LelevatorRequestsdone:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits


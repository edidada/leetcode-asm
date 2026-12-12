# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4024. Nearest Available Drone
    # int nearestDrone(int **drones, int dronesSize, int *dronesColSize, int *target, int targetSize)
    # 依次检查每架无人机能否覆盖目标，取曼哈顿距离最小者，距离相同取下标最小。
    #
    # System V AMD64 ABI: rdi = drones, esi = n, rdx = colSize, rcx = target, r8d = targetSize
    .text
    .globl nearestDrone
nearestDrone:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # drones
    movl %esi, %r13d  # n
    movl (%rcx), %r14d  # tx
    movl 4(%rcx), %r15d  # ty
    movl $-1, %ebx  # 答案下标
    movl $2147483647, %ebp  # 最优距离
    xorl %ecx, %ecx
.LnearestDroneloop:
    cmpl %r13d, %ecx
    jge .LnearestDronedone
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rdx  # [x, y, range]
    movl (%rdx), %r8d
    subl %r14d, %r8d
    movl %r8d, %r9d
    negl %r9d
    cmpl $0, %r8d
    jge .LnearestDroneax
    movl %r9d, %r8d
.LnearestDroneax:
    movl 4(%rdx), %r9d
    subl %r15d, %r9d
    movl %r9d, %r10d
    negl %r10d
    cmpl $0, %r9d
    jge .LnearestDroneay
    movl %r10d, %r9d
.LnearestDroneay:
    addl %r9d, %r8d  # 曼哈顿距离
    cmpl 8(%rdx), %r8d  # 射程
    jg .LnearestDronenext
    cmpl %ebp, %r8d
    jge .LnearestDronenext  # 同距离保留更小下标
    movl %r8d, %ebp
    movl %ecx, %ebx
.LnearestDronenext:
    incl %ecx
    jmp .LnearestDroneloop
.LnearestDronedone:
    movl %ebx, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


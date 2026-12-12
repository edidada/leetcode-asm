# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1344. Angle Between Hands of a Clock
    # double angleClock(int hour, int minutes)
    # 用"半度"为单位做整数运算避免浮点误差：时针 60*hour + minutes，分针 12*minutes，
    # 取差值与 720 的补角中较小者，最后除以 2。
    #
    # System V AMD64 ABI: edi = hour, esi = minutes
    .section .rodata
half:
    .quad 0x3fe0000000000000
    .text
    .globl angleClock
angleClock:
    movl %edi, %eax  # hour
    cmpl $12, %eax
    jne .LangleClockok
    xorl %eax, %eax  # 12 点当作 0 点
.LangleClockok:
    imull $60, %eax
    addl %esi, %eax  # 时针（半度单位）
    movl %esi, %edx
    imull $12, %edx  # 分针（半度单位）
    subl %edx, %eax
    movl %eax, %ecx
    negl %ecx
    cmpl $0, %eax
    cmovll %ecx, %eax  # 取绝对值
    movl $720, %ecx
    subl %eax, %ecx
    cmpl %ecx, %eax
    cmovgl %ecx, %eax  # 取较小角
    cvtsi2sdl %eax, %xmm0
    mulsd half(%rip), %xmm0
    ret
    .section .note.GNU-stack,"",@progbits


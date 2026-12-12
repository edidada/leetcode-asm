# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3648. Minimum Sensors to Cover Grid
    # int minSensors(int n, int m, int k)
    # 一个传感器覆盖切比雪夫距离 <= k 的方格，即 (2k+1) x (2k+1) 的正方形。
    # 行、列分别用长度为 2k+1 的区间覆盖，答案为
    #   ceil(n / (2k+1)) * ceil(m / (2k+1))
    #
    # System V AMD64 ABI: edi = n, esi = m, edx = k
    .text
    .globl minSensors
minSensors:
    movl %esi, %r8d  # m
    leal 1(%rdx,%rdx,1), %ecx  # cover = 2k + 1
    movl %edi, %eax
    addl %ecx, %eax
    decl %eax
    xorl %edx, %edx
    divl %ecx
    movl %eax, %r9d  # ceil(n / cover)
    movl %r8d, %eax
    addl %ecx, %eax
    decl %eax
    xorl %edx, %edx
    divl %ecx
    imull %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits


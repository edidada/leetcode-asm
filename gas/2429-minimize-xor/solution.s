# LeetCode 2429. Minimize XOR
# int minimizeXor(int num1, int num2)
# 先统计 num2 的置位数，再优先在 num1 已有的高位上放 1，剩余位从低位补足。
#
# System V AMD64 ABI: edi = num1, esi = num2, 返回值 eax

    .text
    .globl  minimizeXor
    .type   minimizeXor, @function
minimizeXor:
    # 统计 num2 的 popcount
    movl    %esi, %eax
    xorl    %ecx, %ecx
.Lmx_popcount:
    testl   %eax, %eax
    jz      .Lmx_got_count
    movl    %eax, %edx
    andl    $1, %edx
    addl    %edx, %ecx
    shrl    $1, %eax
    jmp     .Lmx_popcount
.Lmx_got_count:
    xorl    %eax, %eax              # 结果
    movl    %ecx, %r8d              # 还需要放置的 1 的数量

    # 第一轮：复用 num1 的高位
    movl    $30, %ecx
.Lmx_reuse:
    testl   %r8d, %r8d
    jz      .Lmx_ret
    testl   %ecx, %ecx
    js      .Lmx_fill
    btl     %ecx, %edi
    jnc     .Lmx_reuse_next
    btsl    %ecx, %eax
    decl    %r8d
.Lmx_reuse_next:
    decl    %ecx
    jmp     .Lmx_reuse

    # 第二轮：从低位补足未使用的 1
.Lmx_fill:
    xorl    %ecx, %ecx
.Lmx_fill_loop:
    testl   %r8d, %r8d
    jz      .Lmx_ret
    cmpl    $31, %ecx
    jg      .Lmx_ret
    btl     %ecx, %eax
    jc      .Lmx_fill_next
    btsl    %ecx, %eax
    decl    %r8d
.Lmx_fill_next:
    incl    %ecx
    jmp     .Lmx_fill_loop

.Lmx_ret:
    ret
    .size   minimizeXor, .-minimizeXor

    .section .note.GNU-stack,"",@progbits
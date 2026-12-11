# LeetCode 2269. Find the K-Beauty of a Number
# int divisorSubstrings(int num, int k)
# 把 num 转成十进制字符串，滑动长度为 k 的窗口，将窗口解释为整数，
# 若该整数非零且能整除 num，则计数加一。
#
# System V AMD64 ABI: edi = num, esi = k, 返回值 eax

    .text
    .globl  divisorSubstrings
    .type   divisorSubstrings, @function
divisorSubstrings:
    subq    $32, %rsp
    movl    %edi, %eax
    xorl    %ecx, %ecx
    movl    $10, %r8d
.Lds_extract:
    xorl    %edx, %edx
    divl    %r8d
    addl    $48, %edx               # '0'
    movb    %dl, (%rsp,%rcx)
    incl    %ecx
    testl   %eax, %eax
    jnz     .Lds_extract

    xorl    %eax, %eax              # 反转成高位在前的字符串
    leal    -1(%rcx), %edx
.Lds_reverse:
    cmpl    %edx, %eax
    jge     .Lds_ready
    movb    (%rsp,%rax), %r8b
    movb    (%rsp,%rdx), %r9b
    movb    %r9b, (%rsp,%rax)
    movb    %r8b, (%rsp,%rdx)
    incl    %eax
    decl    %edx
    jmp     .Lds_reverse

.Lds_ready:
    movl    %edi, %r11d             # num
    movl    %esi, %r10d             # k
    xorl    %edi, %edi              # 计数
    xorl    %r9d, %r9d              # 窗口起点
.Lds_window:
    leal    (%r9,%r10), %eax        # 窗口结束位置
    cmpl    %ecx, %eax
    jg      .Lds_done
    movl    %r9d, %esi              # 窗口内下标
    xorl    %r8d, %r8d              # 窗口数值
.Lds_digit:
    cmpl    %eax, %esi
    jge     .Lds_check
    imull   $10, %r8d
    movzbl  (%rsp,%rsi), %edx
    subl    $48, %edx               # '0'
    addl    %edx, %r8d
    incl    %esi
    jmp     .Lds_digit
.Lds_check:
    testl   %r8d, %r8d              # 0 不能作除数
    jz      .Lds_next
    movl    %r11d, %eax
    xorl    %edx, %edx
    divl    %r8d
    testl   %edx, %edx
    jnz     .Lds_next
    incl    %edi
.Lds_next:
    incl    %r9d
    jmp     .Lds_window

.Lds_done:
    movl    %edi, %eax
    addq    $32, %rsp
    ret
    .size   divisorSubstrings, .-divisorSubstrings

    .section .note.GNU-stack,"",@progbits
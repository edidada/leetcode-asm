# LeetCode 1663. Smallest String With A Given Numeric Value
# char *getSmallestString(int n, int k)
# 先全部填 a，剩余 k-n 从末尾尽量填 z，最后一个非 z 位置填 a + 剩余值，
# 得到字典序最小的字符串。
#
# System V AMD64 ABI: edi = n, esi = k, 返回值 rax

    .text
    .globl  getSmallestString
    .type   getSmallestString, @function
getSmallestString:
    leaq    smallest_string_buf(%rip), %r8

    xorl    %ecx, %ecx
.Lgs_fill:
    cmpl    %edi, %ecx
    jge     .Lgs_fill_done
    movb    $97, (%r8,%rcx)         # 'a'
    incl    %ecx
    jmp     .Lgs_fill

.Lgs_fill_done:
    movb    $0, (%r8,%rcx)          # ecx == n
    subl    %edi, %esi              # 剩余可分配的值
    movl    %edi, %ecx
    decl    %ecx                    # 从末尾开始

.Lgs_zloop:
    cmpl    $25, %esi
    jl      .Lgs_partial
    movb    $122, (%r8,%rcx)        # 'z'
    subl    $25, %esi
    decl    %ecx
    jmp     .Lgs_zloop

.Lgs_partial:
    testl   %esi, %esi
    jle     .Lgs_done
    movl    %esi, %eax
    addl    $97, %eax               # 'a'
    movb    %al, (%r8,%rcx)

.Lgs_done:
    movq    %r8, %rax
    ret
    .size   getSmallestString, .-getSmallestString

    .bss
smallest_string_buf:
    .zero   100002

    .section .note.GNU-stack,"",@progbits
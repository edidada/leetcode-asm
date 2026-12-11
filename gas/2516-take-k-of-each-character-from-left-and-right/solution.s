# LeetCode 2516. Take K of Each Character From Left and Right
# int takeCharacters(char *s, int k)
# 反向思考：要取走至少 k 个 'a'、'b'、'c'，等价于在字符串中间保留
# 一段尽可能长的子串，使得每种字符在子串中的出现次数不超过 总数 - k。
# 用滑动窗口求这段最长保留区间，答案为 n - 最长长度。
#
# System V AMD64 ABI: rdi = s, esi = k, 返回值 eax

    .text
    .globl  takeCharacters
    .type   takeCharacters, @function
takeCharacters:
    leaq    tk_total(%rip), %r8
    movl    $0, (%r8)
    movl    $0, 4(%r8)
    movl    $0, 8(%r8)

    xorl    %r9d, %r9d              # n
.Ltk_len:
    movzbl  (%rdi,%r9), %eax
    testb   %al, %al
    jz      .Ltk_len_done
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incl    %r9d
    jmp     .Ltk_len
.Ltk_len_done:
    cmpl    %esi, (%r8)
    jl      .Ltk_fail
    cmpl    %esi, 4(%r8)
    jl      .Ltk_fail
    cmpl    %esi, 8(%r8)
    jl      .Ltk_fail

    leaq    tk_win(%rip), %r10
    movl    $0, (%r10)
    movl    $0, 4(%r10)
    movl    $0, 8(%r10)
    xorl    %ecx, %ecx              # left
    xorl    %edx, %edx              # right
    xorl    %r11d, %r11d            # best kept length

.Ltk_window:
    cmpl    %r9d, %edx
    jge     .Ltk_done
    movzbl  (%rdi,%rdx), %eax
    subl    $97, %eax
    incl    (%r10,%rax,4)

.Ltk_shrink:
    movl    (%r8), %eax
    subl    (%r10), %eax
    cmpl    %esi, %eax
    jl      .Ltk_do_shrink
    movl    4(%r8), %eax
    subl    4(%r10), %eax
    cmpl    %esi, %eax
    jl      .Ltk_do_shrink
    movl    8(%r8), %eax
    subl    8(%r10), %eax
    cmpl    %esi, %eax
    jl      .Ltk_do_shrink
    jmp     .Ltk_shrink_done

.Ltk_do_shrink:
    movzbl  (%rdi,%rcx), %eax
    subl    $97, %eax
    decl    (%r10,%rax,4)
    incl    %ecx
    jmp     .Ltk_shrink

.Ltk_shrink_done:
    movl    %edx, %eax
    subl    %ecx, %eax
    incl    %eax
    cmpl    %r11d, %eax
    jle     .Ltk_no_better
    movl    %eax, %r11d
.Ltk_no_better:
    incl    %edx
    jmp     .Ltk_window

.Ltk_done:
    movl    %r9d, %eax
    subl    %r11d, %eax
    ret
.Ltk_fail:
    movl    $-1, %eax
    ret
    .size   takeCharacters, .-takeCharacters

    .bss
    .align  4
tk_total:
    .zero   12
tk_win:
    .zero   12

    .section .note.GNU-stack,"",@progbits
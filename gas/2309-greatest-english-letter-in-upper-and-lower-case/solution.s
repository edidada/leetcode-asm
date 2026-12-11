# LeetCode 2309. Greatest English Letter in Upper and Lower Case
# char *greatestLetter(char *s)
# 用两个位图记录出现过的大写和小写字母，
# 从 'Z' 向下找同时出现过的最大字母。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  greatestLetter
    .type   greatestLetter, @function
greatestLetter:
    leaq    greatest_buffer(%rip), %r8
    movb    $0, (%r8)
    movb    $0, 1(%r8)
    xorl    %r9d, %r9d              # 小写字母位图
    xorl    %r10d, %r10d            # 大写字母位图
    xorl    %ecx, %ecx

.Lgl_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lgl_search
    cmpb    $97, %al                # 'a'
    jb      .Lgl_try_upper
    cmpb    $122, %al               # 'z'
    ja      .Lgl_next
    movzbl  %al, %edx
    subl    $97, %edx
    btsq    %rdx, %r9               # 标记小写字母
    jmp     .Lgl_next

.Lgl_try_upper:
    cmpb    $65, %al                # 'A'
    jb      .Lgl_next
    cmpb    $90, %al                # 'Z'
    ja      .Lgl_next
    movzbl  %al, %edx
    subl    $65, %edx
    btsq    %rdx, %r10              # 标记大写字母
.Lgl_next:
    incl    %ecx
    jmp     .Lgl_loop

.Lgl_search:
    movl    $25, %ecx               # 从 'Z' 向下搜索
.Lgl_sloop:
    cmpl    $0, %ecx
    jl      .Lgl_none
    btq     %rcx, %r9
    jnc     .Lgl_snext
    btq     %rcx, %r10
    jnc     .Lgl_snext
    addb    $65, %cl                # 'A'
    movb    %cl, (%r8)
    movb    $0, 1(%r8)
    jmp     .Lgl_ret
.Lgl_snext:
    decl    %ecx
    jmp     .Lgl_sloop

.Lgl_none:
    movb    $0, (%r8)
    movb    $0, 1(%r8)
.Lgl_ret:
    movq    %r8, %rax
    ret
    .size   greatestLetter, .-greatestLetter

    .bss
greatest_buffer:
    .zero   2

    .section .note.GNU-stack,"",@progbits
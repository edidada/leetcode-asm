# LeetCode 1839. Longest Substring Of All Vowels in Order
# int longestBeautifulSubstring(char *word)
# 扫描字符组：组内字符必须非递减，且只有以 a 开头并能延伸到 u 的组才合法。
#
# System V AMD64 ABI: rdi = word

    .text
    .globl  longestBeautifulSubstring
    .type   longestBeautifulSubstring, @function
longestBeautifulSubstring:
    xorl    %r8d, %r8d              # i
    xorl    %r9d, %r9d              # best
.Llb_loop:
    movb    (%rdi,%r8), %al
    testb   %al, %al
    jz      .Llb_done
    cmpb    $97, %al                # 'a'
    je      .Llb_start
    incl    %r8d
    jmp     .Llb_loop

.Llb_start:
    movl    %r8d, %ecx              # j
    movl    $1, %r10d               # 组内不同字符数，起点是 a
.Llb_grow:
    movb    1(%rdi,%rcx), %al
    testb   %al, %al
    jz      .Llb_group_end
    movb    (%rdi,%rcx), %dl
    cmpb    %dl, %al
    jb      .Llb_group_end          # 字符递减，组结束
    je      .Llb_same_char
    incl    %r10d                   # 进入新的（更大的）字符
.Llb_same_char:
    incl    %ecx
    jmp     .Llb_grow

.Llb_group_end:
    movb    (%rdi,%rcx), %al
    cmpb    $117, %al               # 'u'
    jne     .Llb_advance
    cmpl    $5, %r10d               # 必须集齐 a,e,i,o,u
    jne     .Llb_advance
    movl    %ecx, %eax
    subl    %r8d, %eax
    incl    %eax
    cmpl    %r9d, %eax
    jle     .Llb_advance
    movl    %eax, %r9d

.Llb_advance:
    leal    1(%rcx), %r8d
    jmp     .Llb_loop

.Llb_done:
    movl    %r9d, %eax
    ret
    .size   longestBeautifulSubstring, .-longestBeautifulSubstring

    .section .note.GNU-stack,"",@progbits
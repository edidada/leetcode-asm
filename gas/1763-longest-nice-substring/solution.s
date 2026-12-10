# LeetCode 1763. Longest Nice Substring
# char *longestNiceSubstring(char *s)
# 枚举所有子串，用两个 26 位掩码分别记录小写、大写字母的出现情况。
# 当两个掩码相等时，子串中每个字母的大小写都成对出现，即为 nice 子串。
#
# System V AMD64 ABI: rdi = s, 返回值 rax = 静态缓冲区指针

    .text
    .globl  longestNiceSubstring
    .type   longestNiceSubstring, @function
longestNiceSubstring:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    xorl    %r11d, %r11d            # n = strlen(s)
.Lln_len:
    cmpb    $0, (%rdi,%r11)
    je      .Lln_len_done
    incl    %r11d
    jmp     .Lln_len
.Lln_len_done:
    xorl    %r8d, %r8d              # bestStart
    xorl    %r9d, %r9d              # bestLen
    xorl    %r12d, %r12d            # i
.Lln_outer:
    cmpl    %r11d, %r12d
    jge     .Lln_copy
    xorl    %r13d, %r13d            # lowMask
    xorl    %r14d, %r14d            # highMask
    movl    %r12d, %r15d            # j
.Lln_inner:
    cmpl    %r11d, %r15d
    jge     .Lln_next_i
    movzbl  (%rdi,%r15), %eax
    cmpl    $97, %eax               # 'a'
    jb      .Lln_upper
    cmpl    $122, %eax              # 'z'
    ja      .Lln_upper
    subl    $97, %eax
    movl    $1, %ebx
    movl    %eax, %ecx
    shll    %cl, %ebx
    orl     %ebx, %r13d             # 记录小写字母
    jmp     .Lln_check
.Lln_upper:
    cmpl    $65, %eax               # 'A'
    jb      .Lln_check
    cmpl    $90, %eax               # 'Z'
    ja      .Lln_check
    subl    $65, %eax
    movl    $1, %ebx
    movl    %eax, %ecx
    shll    %cl, %ebx
    orl     %ebx, %r14d             # 记录大写字母
.Lln_check:
    cmpl    %r14d, %r13d
    jne     .Lln_next_j
    movl    %r15d, %eax
    subl    %r12d, %eax
    incl    %eax                    # 长度 = j - i + 1
    cmpl    %r9d, %eax
    jle     .Lln_next_j
    movl    %eax, %r9d
    movl    %r12d, %r8d
.Lln_next_j:
    incl    %r15d
    jmp     .Lln_inner
.Lln_next_i:
    incl    %r12d
    jmp     .Lln_outer

.Lln_copy:
    leaq    nice_buffer(%rip), %r10
    leaq    (%rdi,%r8), %rbx        # s + bestStart
    xorl    %ecx, %ecx
.Lln_copy_loop:
    cmpl    %r9d, %ecx
    jge     .Lln_term
    movb    (%rbx,%rcx), %al
    movb    %al, (%r10,%rcx)
    incl    %ecx
    jmp     .Lln_copy_loop
.Lln_term:
    movb    $0, (%r10,%rcx)
    movq    %r10, %rax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   longestNiceSubstring, .-longestNiceSubstring

    .bss
nice_buffer:
    .zero   128

    .section .note.GNU-stack,"",@progbits
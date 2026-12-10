# LeetCode 1624. Largest Substring Between Two Equal Characters
# int maxLengthBetweenEqualCharacters(char *s)
# 记录 26 个小写字母首次出现的位置，再次遇到时计算中间子串长度并取最大。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  maxLengthBetweenEqualCharacters
    .type   maxLengthBetweenEqualCharacters, @function
maxLengthBetweenEqualCharacters:
    subq    $104, %rsp              # 26 个 int 的首位置表
    movq    %rsp, %r8
    movl    $-1, %eax
    xorl    %ecx, %ecx

.Lml_init:
    cmpl    $26, %ecx
    jge     .Lml_scan
    movl    $-1, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lml_init

.Lml_scan:
    xorl    %ecx, %ecx              # current index
    movl    $-1, %edx               # best length

.Lml_scan_loop:
    movzbl  (%rdi,%rcx), %r9d
    testl   %r9d, %r9d
    jz      .Lml_done
    subl    $97, %r9d               # 'a'
    movl    (%r8,%r9,4), %r10d
    cmpl    $-1, %r10d
    jne     .Lml_seen
    movl    %ecx, (%r8,%r9,4)
    jmp     .Lml_next

.Lml_seen:
    movl    %ecx, %r11d
    subl    %r10d, %r11d
    decl    %r11d                   # length between equal chars
    cmpl    %edx, %r11d
    cmovg   %r11d, %edx

.Lml_next:
    incl    %ecx
    jmp     .Lml_scan_loop

.Lml_done:
    movl    %edx, %eax
    addq    $104, %rsp
    ret
    .size   maxLengthBetweenEqualCharacters, .-maxLengthBetweenEqualCharacters

    .section .note.GNU-stack,"",@progbits
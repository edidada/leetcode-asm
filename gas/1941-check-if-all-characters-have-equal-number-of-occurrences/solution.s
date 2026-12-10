# LeetCode 1941. Check if All Characters Have Equal Number of Occurrences
# bool areOccurrencesEqual(char *s)
# 统计 26 个字母的出现次数，所有非零次数必须相等。
#
# System V AMD64 ABI: rdi = s, 返回值 eax (0/1)

    .text
    .globl  areOccurrencesEqual
    .type   areOccurrencesEqual, @function
areOccurrencesEqual:
    subq    $128, %rsp
    movq    %rdi, %r9               # s
    movq    %rsp, %r8               # counts[26]（每个 4 字节）
    xorl    %eax, %eax
    movl    $32, %ecx
    movq    %r8, %rdi
    cld
    rep stosl                       # 清零 128 字节

.Lao_count:
    movzbl  (%r9), %eax
    testb   %al, %al
    jz      .Lao_check
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incq    %r9
    jmp     .Lao_count

.Lao_check:
    xorl    %ecx, %ecx
    xorl    %edx, %edx              # 基准次数
.Lao_cloop:
    cmpl    $26, %ecx
    jge     .Lao_yes
    movl    (%r8,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lao_next
    testl   %edx, %edx
    jnz     .Lao_compare
    movl    %eax, %edx              # 记录第一个非零次数
    jmp     .Lao_next
.Lao_compare:
    cmpl    %edx, %eax
    jne     .Lao_no
.Lao_next:
    incl    %ecx
    jmp     .Lao_cloop

.Lao_yes:
    movl    $1, %eax
    addq    $128, %rsp
    ret
.Lao_no:
    xorl    %eax, %eax
    addq    $128, %rsp
    ret
    .size   areOccurrencesEqual, .-areOccurrencesEqual

    .section .note.GNU-stack,"",@progbits
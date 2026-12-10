# LeetCode 1910. Remove All Occurrences of a Substring
# char *removeOccurrences(char *s, char *part)
# 把 s 复制到静态缓冲区，反复查找最左侧的 part：
# 找到后把后面的内容整体左移覆盖它，再从缓冲区开头重新查找，直到不存在。
#
# System V AMD64 ABI: rdi = s, rsi = part, 返回值 rax

    .text
    .globl  removeOccurrences
    .type   removeOccurrences, @function
removeOccurrences:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    movq    %rsi, %r13              # part
    leaq    ro_buffer(%rip), %r15

    xorl    %ecx, %ecx
.Lro_copy:
    movb    (%r12,%rcx), %al
    movb    %al, (%r15,%rcx)
    testb   %al, %al
    jz      .Lro_copied
    incl    %ecx
    jmp     .Lro_copy

.Lro_copied:
    xorl    %r14d, %r14d            # part 长度
.Lro_plen:
    cmpb    $0, (%r13,%r14)
    je      .Lro_have_plen
    incl    %r14d
    jmp     .Lro_plen
.Lro_have_plen:
    testl   %r14d, %r14d
    jz      .Lro_not_found

.Lro_search:
    xorl    %ebx, %ebx              # 当前扫描位置
.Lro_scan:
    cmpb    $0, (%r15,%rbx)
    je      .Lro_not_found
    leaq    (%r15,%rbx), %rdx
    xorl    %ecx, %ecx
.Lro_cmp:
    movb    (%r13,%rcx), %al
    testb   %al, %al
    jz      .Lro_found
    cmpb    (%rdx,%rcx), %al
    jne     .Lro_next
    incl    %ecx
    jmp     .Lro_cmp
.Lro_next:
    incl    %ebx
    jmp     .Lro_scan

.Lro_found:
    leaq    (%r15,%rbx), %rsi
    addq    %rcx, %rsi              # 源：匹配之后的内容
    movq    %r15, %rdi
    addq    %rbx, %rdi              # 目标：匹配起点
.Lro_shift:
    movb    (%rsi), %al
    movb    %al, (%rdi)
    incq    %rsi
    incq    %rdi
    testb   %al, %al
    jnz     .Lro_shift
    jmp     .Lro_search

.Lro_not_found:
    movq    %r15, %rax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   removeOccurrences, .-removeOccurrences

    .bss
ro_buffer:
    .zero   1005

    .section .note.GNU-stack,"",@progbits
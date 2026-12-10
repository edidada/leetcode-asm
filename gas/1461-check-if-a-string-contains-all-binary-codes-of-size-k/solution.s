# LeetCode 1461. Check If a String Contains All Binary Codes of Size K
# bool hasAllCodes(char *s, int k)
# 统计所有长度为 k 的子串对应的二进制值并去重，最终应恰好有 2^k 个不同值。
#
# System V AMD64 ABI: rdi = s, esi = k, 返回值 al

    .text
    .globl  hasAllCodes
    .type   hasAllCodes, @function
hasAllCodes:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    xorl    %r9d, %r9d
.Lhc_strlen:
    cmpb    $0, (%rdi,%r9)
    je      .Lhc_have_len
    incl    %r9d
    jmp     .Lhc_strlen

.Lhc_have_len:
    cmpl    $1, %esi
    jl      .Lhc_false
    cmpl    $20, %esi
    jg      .Lhc_false
    cmpl    %r9d, %esi
    jg      .Lhc_false

    movl    %esi, %ecx
    movl    $1, %r8d
    shll    %cl, %r8d               # need = 2^k

    movl    %r9d, %ebx
    subl    %esi, %ebx
    incl    %ebx                    # windows = n - k + 1
    cmpl    %ebx, %r8d
    jg      .Lhc_false

    leaq    all_codes_table(%rip), %r10
    xorl    %ecx, %ecx
.Lhc_zero:
    cmpl    %r8d, %ecx
    jge     .Lhc_scan_setup
    movb    $0, (%r10,%rcx)
    incl    %ecx
    jmp     .Lhc_zero

.Lhc_scan_setup:
    xorl    %r11d, %r11d            # 不同子串数量
    xorl    %eax, %eax              # i
.Lhc_outer:
    cmpl    %ebx, %eax
    jge     .Lhc_check
    leaq    (%rdi,%rax), %r13
    xorl    %edx, %edx              # 窗口二进制值
    xorl    %ecx, %ecx              # j
.Lhc_inner:
    cmpl    %esi, %ecx
    jge     .Lhc_store
    shll    $1, %edx
    movzbl  (%r13,%rcx), %r12d
    subl    $48, %r12d
    addl    %r12d, %edx
    incl    %ecx
    jmp     .Lhc_inner
.Lhc_store:
    cmpb    $0, (%r10,%rdx)
    jne     .Lhc_next
    movb    $1, (%r10,%rdx)
    incl    %r11d
.Lhc_next:
    incl    %eax
    jmp     .Lhc_outer

.Lhc_check:
    xorl    %eax, %eax
    cmpl    %r8d, %r11d
    sete    %al
    jmp     .Lhc_ret
.Lhc_false:
    xorl    %eax, %eax
.Lhc_ret:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   hasAllCodes, .-hasAllCodes

    .bss
all_codes_table:
    .zero   1048576

    .section .note.GNU-stack,"",@progbits
# LeetCode 2301. Match Substring After Replacement
# bool matchReplacement(char *s, char *sub, char ***mappings,
#                       int mappingsSize, int *mappingsColSize)
# 建立字符替换表：mappings 中的 [old, new] 表示 sub 中的 old 可以匹配 s 中的 new。
# 然后枚举 s 的每个起点，逐字符检查。
#
# System V AMD64 ABI: rdi = s, rsi = sub, rdx = mappings,
#                     ecx = mappingsSize, r8 = mappingsColSize

    .text
    .globl  matchReplacement
    .type   matchReplacement, @function
matchReplacement:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movq    %rsi, %r13
    movq    %rdx, %r14
    movl    %ecx, %r15d

    leaq    mr_map(%rip), %rdi
    xorl    %eax, %eax
    movl    $8192, %ecx
    cld
    rep stosq

    xorl    %ecx, %ecx
.Lmr_build:
    cmpl    %r15d, %ecx
    jge     .Lmr_build_done
    movq    (%r14,%rcx,8), %rax     # mapping = {old, new}
    movq    (%rax), %r9
    movzbl  (%r9), %edi             # old
    movq    8(%rax), %r9
    movzbl  (%r9), %esi             # new
    shll    $8, %edi
    addl    %esi, %edi
    leaq    mr_map(%rip), %r8
    movb    $1, (%r8,%rdi)
    incl    %ecx
    jmp     .Lmr_build
.Lmr_build_done:
    leaq    mr_map(%rip), %r8

    # 计算两个字符串长度
    xorl    %ebx, %ebx
.Lmr_len_s:
    cmpb    $0, (%r12,%rbx)
    je      .Lmr_len_s_done
    incq    %rbx
    jmp     .Lmr_len_s
.Lmr_len_s_done:
    xorl    %ebp, %ebp
.Lmr_len_sub:
    cmpb    $0, (%r13,%rbp)
    je      .Lmr_len_sub_done
    incq    %rbp
    jmp     .Lmr_len_sub
.Lmr_len_sub_done:
    cmpq    %rbx, %rbp
    jg      .Lmr_bad
    movq    %rbx, %r10
    subq    %rbp, %r10              # 最后一个起点

    xorl    %r9d, %r9d              # start
.Lmr_start:
    cmpq    %r10, %r9
    jg      .Lmr_bad
    xorl    %ecx, %ecx              # j
.Lmr_match:
    cmpq    %rbp, %rcx
    jge     .Lmr_good
    leaq    (%r9,%rcx), %rax
    movzbl  (%r12,%rax), %edx       # s[start+j]
    movzbl  (%r13,%rcx), %edi       # sub[j]
    cmpl    %edi, %edx
    je      .Lmr_next_char
    shll    $8, %edi
    addl    %edx, %edi              # sub 字符在前，s 字符在后
    cmpb    $0, (%r8,%rdi)
    je      .Lmr_next_start
.Lmr_next_char:
    incq    %rcx
    jmp     .Lmr_match
.Lmr_next_start:
    incq    %r9
    jmp     .Lmr_start

.Lmr_good:
    movl    $1, %eax
    jmp     .Lmr_done
.Lmr_bad:
    xorl    %eax, %eax
.Lmr_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   matchReplacement, .-matchReplacement

    .bss
    .align  1
mr_map:
    .zero   65536

    .section .note.GNU-stack,"",@progbits
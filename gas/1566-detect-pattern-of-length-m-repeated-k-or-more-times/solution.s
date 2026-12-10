# LeetCode 1566. Detect Pattern of Length M Repeated K or More Times
# bool containsPattern(int *arr, int arrSize, int m, int k)
# 枚举起点 i，把 arr[i+j] 与 arr[i+j-m] 逐个比较；连续匹配 (k-1)*m 个即成功。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, edx = m, ecx = k

    .text
    .globl  containsPattern
    .type   containsPattern, @function
containsPattern:
    pushq   %rbx
    pushq   %r12
    movl    %edx, %r12d
    imull   %ecx, %r12d             # mk = m * k
    movl    %r12d, %r10d
    subl    %edx, %r10d             # need = (k-1) * m
    movl    %esi, %r8d
    subl    %r12d, %r8d             # 最大起点
    js      .Lcp_false_pop
    xorl    %r9d, %r9d              # i
.Lcp_outer:
    cmpl    %r8d, %r9d
    jg      .Lcp_false_pop
    xorl    %ecx, %ecx              # 已匹配个数
    movl    %r9d, %r11d
    addl    %edx, %r11d             # j = i + m
    movl    %r9d, %eax
    addl    %r12d, %eax             # limit = i + m*k
.Lcp_inner:
    cmpl    %eax, %r11d
    jge     .Lcp_inner_done
    movl    %r11d, %ebx
    subl    %edx, %ebx              # j - m
    movl    (%rdi,%rbx,4), %ebx
    cmpl    (%rdi,%r11,4), %ebx
    jne     .Lcp_inner_done
    incl    %ecx
    incl    %r11d
    jmp     .Lcp_inner
.Lcp_inner_done:
    cmpl    %r10d, %ecx
    je      .Lcp_true_pop
    incl    %r9d
    jmp     .Lcp_outer

.Lcp_true_pop:
    movl    $1, %eax
    popq    %r12
    popq    %rbx
    ret
.Lcp_false_pop:
    xorl    %eax, %eax
    popq    %r12
    popq    %rbx
    ret
    .size   containsPattern, .-containsPattern

    .section .note.GNU-stack,"",@progbits
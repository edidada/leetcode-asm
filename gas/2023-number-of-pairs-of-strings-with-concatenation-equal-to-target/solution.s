# LeetCode 2023. Number of Pairs of Strings With Concatenation Equal to Target
# int numOfPairs(char **nums, int numsSize, char *target)
# 枚举所有有序数对 (i, j)，i 不等于 j，检查两串拼接后是否等于 target。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = target

    .text
    .globl  numOfPairs
    .type   numOfPairs, @function
numOfPairs:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # nums
    movl    %esi, %r12d             # n
    movq    %rdx, %r13              # target
    xorl    %r14d, %r14d
.Lnp_target_len:
    cmpb    $0, (%r13,%r14)
    je      .Lnp_target_len_done
    incl    %r14d
    jmp     .Lnp_target_len
.Lnp_target_len_done:
    xorl    %r15d, %r15d            # answer
    xorl    %r8d, %r8d              # i

.Lnp_outer:
    cmpl    %r12d, %r8d
    jge     .Lnp_done
    movq    (%rbx,%r8,8), %rdi      # a
    xorl    %ecx, %ecx
.Lnp_len_a:
    cmpb    $0, (%rdi,%rcx)
    je      .Lnp_len_a_done
    incl    %ecx
    jmp     .Lnp_len_a
.Lnp_len_a_done:
    xorl    %r9d, %r9d              # j

.Lnp_inner:
    cmpl    %r12d, %r9d
    jge     .Lnp_next_i
    cmpl    %r8d, %r9d
    je      .Lnp_next_j
    movq    (%rbx,%r9,8), %rsi      # b
    xorl    %r10d, %r10d
.Lnp_len_b:
    cmpb    $0, (%rsi,%r10)
    je      .Lnp_len_b_done
    incl    %r10d
    jmp     .Lnp_len_b
.Lnp_len_b_done:
    movl    %ecx, %eax
    addl    %r10d, %eax
    cmpl    %r14d, %eax
    jne     .Lnp_next_j

    xorl    %r11d, %r11d
.Lnp_cmp_a:
    cmpl    %ecx, %r11d
    jge     .Lnp_cmp_b_start
    movb    (%rdi,%r11), %al
    cmpb    (%r13,%r11), %al
    jne     .Lnp_next_j
    incl    %r11d
    jmp     .Lnp_cmp_a

.Lnp_cmp_b_start:
    leaq    (%r13,%rcx), %rdx
    xorl    %r11d, %r11d
.Lnp_cmp_b:
    cmpl    %r10d, %r11d
    jge     .Lnp_match
    movb    (%rsi,%r11), %al
    cmpb    (%rdx,%r11), %al
    jne     .Lnp_next_j
    incl    %r11d
    jmp     .Lnp_cmp_b
.Lnp_match:
    incl    %r15d

.Lnp_next_j:
    incl    %r9d
    jmp     .Lnp_inner
.Lnp_next_i:
    incl    %r8d
    jmp     .Lnp_outer
.Lnp_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   numOfPairs, .-numOfPairs

    .section .note.GNU-stack,"",@progbits
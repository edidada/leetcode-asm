# LeetCode 1898. Maximum Number of Removable Characters
# int maximumRemovals(char *s, char *p, int *removable, int removableSize)
# 二分删除的个数 m。对每个 m，把 removable 的前 m 个下标打上时间戳标记，
# 然后在 s 中跳过这些位置，判断 p 是否仍是子序列。
# 时间戳避免每次清空标记数组。
#
# System V AMD64 ABI: rdi = s, rsi = p, rdx = removable, ecx = removableSize,
#                     返回值 eax

    .text
    .globl  maximumRemovals
    .type   maximumRemovals, @function
maximumRemovals:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    movq    %rsi, %r13              # p
    movq    %rdx, %r14              # removable
    movl    %ecx, %r15d             # removableSize

    xorl    %eax, %eax
.Lmr_len_s:
    cmpb    $0, (%r12,%rax)
    je      .Lmr_len_s_done
    incl    %eax
    jmp     .Lmr_len_s
.Lmr_len_s_done:
    movl    %eax, mr_slen(%rip)

    xorl    %eax, %eax
.Lmr_len_p:
    cmpb    $0, (%r13,%rax)
    je      .Lmr_len_p_done
    incl    %eax
    jmp     .Lmr_len_p
.Lmr_len_p_done:
    movl    %eax, mr_plen(%rip)

    # 清空本次可能用到的标记
    leaq    mr_mark(%rip), %rdi
    xorl    %eax, %eax
    movl    mr_slen(%rip), %ecx
    cld
    rep stosl

    xorl    %ebx, %ebx              # 时间戳
    xorl    %r8d, %r8d              # lo
    movl    %r15d, %r9d             # hi
    xorl    %r10d, %r10d            # ans
.Lmr_bs:
    cmpl    %r9d, %r8d
    jg      .Lmr_bs_done
    leal    (%r8,%r9), %eax
    shrl    $1, %eax
    movl    %eax, %r11d             # mid
    incl    %ebx
    movl    %ebx, mr_stamp(%rip)
    call    .Lmr_check
    testl   %eax, %eax
    jz      .Lmr_no
    movl    %r11d, %r10d
    leal    1(%r11), %r8d
    jmp     .Lmr_bs
.Lmr_no:
    leal    -1(%r11), %r9d
    jmp     .Lmr_bs
.Lmr_bs_done:
    movl    %r10d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumRemovals, .-maximumRemovals

# 检查删除前 eax 个下标后，p 是否为 s 的子序列
.Lmr_check:
    pushq   %r8
    pushq   %r9
    pushq   %r10
    pushq   %r11

    leaq    mr_mark(%rip), %rdi
    movl    mr_stamp(%rip), %ecx
    xorl    %edx, %edx
.Lmr_mark:
    cmpl    %eax, %edx
    jge     .Lmr_subseq
    movl    (%r14,%rdx,4), %esi
    movl    %ecx, (%rdi,%rsi,4)
    incl    %edx
    jmp     .Lmr_mark

.Lmr_subseq:
    xorl    %edx, %edx              # s 下标
    xorl    %esi, %esi              # p 下标
    movl    mr_slen(%rip), %r8d
    movl    mr_plen(%rip), %r9d
.Lmr_seq:
    cmpl    %r8d, %edx
    jge     .Lmr_fail
    cmpl    %ecx, (%rdi,%rdx,4)
    je      .Lmr_skip
    movb    (%r12,%rdx), %al
    cmpb    (%r13,%rsi), %al
    jne     .Lmr_skip
    incl    %esi
    cmpl    %r9d, %esi
    jge     .Lmr_success
.Lmr_skip:
    incl    %edx
    jmp     .Lmr_seq
.Lmr_success:
    movl    $1, %eax
    jmp     .Lmr_ret
.Lmr_fail:
    xorl    %eax, %eax
.Lmr_ret:
    popq    %r11
    popq    %r10
    popq    %r9
    popq    %r8
    ret

    .bss
    .align  4
mr_mark:
    .zero   400004
mr_stamp:
    .zero   4
mr_slen:
    .zero   4
mr_plen:
    .zero   4

    .section .note.GNU-stack,"",@progbits
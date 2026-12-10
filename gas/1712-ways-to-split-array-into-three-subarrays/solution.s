# LeetCode 1712. Ways to Split Array Into Three Subarrays
# int waysToSplit(int *nums, int numsSize)
# 前缀和 + 双指针：对每个第一段结尾 i，维护合法的第二段结尾区间 [l, r)。
# 条件为 prefix[i] <= prefix[j]-prefix[i] 且
# prefix[j]-prefix[i] <= total-prefix[j]。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  waysToSplit
    .type   waysToSplit, @function
waysToSplit:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movl    %esi, %r12d             # n
    leaq    ws_prefix(%rip), %r8
    movq    $0, (%r8)
    xorl    %r9d, %r9d              # 前缀和
    xorl    %ecx, %ecx
.Lws_prefix:
    cmpl    %r12d, %ecx
    jge     .Lws_prefix_done
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r9
    movq    %r9, 8(%r8,%rcx,8)
    incl    %ecx
    jmp     .Lws_prefix

.Lws_prefix_done:
    xorl    %r13d, %r13d            # 答案
    movl    $1, %r10d               # p：第一段结束位置（前缀下标）
    movl    $2, %r11d               # l
    movl    $2, %ebx                # r
.Lws_loop:
    movl    %r12d, %eax
    subl    $2, %eax                # p <= n-2
    cmpl    %eax, %r10d
    jg      .Lws_done

    movq    (%r8,%r10,8), %rsi      # left = prefix[p]

    # l 至少为 p+1
    leal    1(%r10), %ecx
    cmpl    %ecx, %r11d
    jge     .Lws_l_ok
    movl    %ecx, %r11d
.Lws_l_ok:
    # 找到第一个 prefix[l] 大于等于 2*left
    leaq    (%rsi,%rsi), %rdx
.Lws_lower:
    movl    %r12d, %eax
    decl    %eax                    # q <= n-1
    cmpl    %eax, %r11d
    jg      .Lws_lower_done
    movq    (%r8,%r11,8), %rcx
    cmpq    %rdx, %rcx
    jge     .Lws_lower_done
    incl    %r11d
    jmp     .Lws_lower
.Lws_lower_done:

    # r 至少为 l
    cmpl    %r11d, %ebx
    jge     .Lws_r_ok
    movl    %r11d, %ebx
.Lws_r_ok:
    # 找到第一个 2*prefix[r] 大于 total+left
    movq    %r9, %rcx
    addq    %rsi, %rcx
.Lws_upper:
    movl    %r12d, %eax
    decl    %eax                    # q <= n-1
    cmpl    %eax, %ebx
    jg      .Lws_upper_done
    movq    (%r8,%rbx,8), %rax
    leaq    (%rax,%rax), %rax
    cmpq    %rcx, %rax
    jg      .Lws_upper_done
    incl    %ebx
    jmp     .Lws_upper
.Lws_upper_done:
    movl    %ebx, %eax
    subl    %r11d, %eax
    addq    %rax, %r13

    incl    %r10d
    jmp     .Lws_loop

.Lws_done:
    movq    %r13, %rax
    movq    $1000000007, %rcx
    xorl    %edx, %edx
    divq    %rcx
    movl    %edx, %eax

    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   waysToSplit, .-waysToSplit

    .bss
    .align  8
ws_prefix:
    .zero   800040

    .section .note.GNU-stack,"",@progbits
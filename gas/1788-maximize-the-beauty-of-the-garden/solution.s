# LeetCode 1788. Maximize the Beauty of the Garden
# int maximumBeauty(int *flowers, int flowersSize)
# 合法花园要求左右端点值相同。中间的负数花可以移除，因此内部分数只累加正数。
# 记录每种值第一次出现时的正数前缀和 Q，之后再次遇到该值时候选为
#   P - Q + 2 * v
# 其中 P 是当前的正数前缀和。取所有候选的最大值。
#
# System V AMD64 ABI: rdi = flowers, esi = flowersSize, 返回值 eax

    .text
    .globl  maximumBeauty
    .type   maximumBeauty, @function
maximumBeauty:
    leaq    beauty_first(%rip), %r8
    xorl    %ecx, %ecx
.Lmb_init:
    cmpl    $20001, %ecx
    jge     .Lmb_scan_init
    movl    $0x7fffffff, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lmb_init

.Lmb_scan_init:
    xorl    %r9d, %r9d              # 正数前缀和 P
    xorl    %r10d, %r10d            # i
    movl    $0x80000000, %r11d      # ans = INT_MIN

.Lmb_scan:
    cmpl    %esi, %r10d
    jge     .Lmb_done
    movl    (%rdi,%r10,4), %eax     # v
    movl    %eax, %ecx
    addl    $10000, %ecx            # 映射到 0..20000
    movl    (%r8,%rcx,4), %edx
    cmpl    $0x7fffffff, %edx
    je      .Lmb_first

    # 候选 = P - Q + 2v
    movl    %r9d, %ecx
    subl    %edx, %ecx
    addl    %eax, %ecx
    addl    %eax, %ecx
    cmpl    %r11d, %ecx
    jle     .Lmb_after
    movl    %ecx, %r11d
    jmp     .Lmb_after

.Lmb_first:
    # Q = P + max(v, 0)
    movl    %r9d, %edx
    testl   %eax, %eax
    jle     .Lmb_no_positive
    addl    %eax, %edx
.Lmb_no_positive:
    movl    %edx, (%r8,%rcx,4)

.Lmb_after:
    testl   %eax, %eax
    jle     .Lmb_next
    addl    %eax, %r9d
.Lmb_next:
    incl    %r10d
    jmp     .Lmb_scan

.Lmb_done:
    movl    %r11d, %eax
    ret
    .size   maximumBeauty, .-maximumBeauty

    .bss
    .align  4
beauty_first:
    .zero   80004

    .section .note.GNU-stack,"",@progbits
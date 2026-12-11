# LeetCode 2517. Maximum Tastiness of Candy Basket
# int maximumTastiness(int *price, int priceSize, int k)
# 排序后二分答案：判断能否选出 k 个价格，使相邻差值都 >= mid。
# 贪心检查：总是选取第一个满足价格差 >= mid 的糖果。
#
# System V AMD64 ABI: rdi = price, esi = priceSize, edx = k, 返回值 eax

    .text
    .globl  maximumTastiness
    .type   maximumTastiness, @function
maximumTastiness:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # price
    movl    %esi, %r13d             # n
    movl    %edx, %r14d             # k

    movq    %r12, %rdi
    leaq    mt_scratch(%rip), %rsi
    movl    %r13d, %edx
    call    .Ltsort
    movq    %rax, %r15              # sorted prices

    xorl    %ebx, %ebx              # lo = 0
    movl    %r13d, %eax
    decl    %eax
    movl    (%r15,%rax,4), %ebp
    subl    (%r15), %ebp            # hi = max - min
    xorl    %r12d, %r12d            # answer

.Lmt_bs:
    cmpl    %ebp, %ebx
    jg      .Lmt_done
    leal    (%rbx,%rbp), %eax
    sarl    $1, %eax                # mid

    movl    $1, %ecx                # chosen count
    movl    (%r15), %edx            # last chosen price
    movl    $1, %esi                # index
.Lmt_chk:
    cmpl    %r13d, %esi
    jge     .Lmt_chk_done
    movl    (%r15,%rsi,4), %edi
    subl    %edx, %edi
    cmpl    %eax, %edi
    jl      .Lmt_chk_next
    movl    (%r15,%rsi,4), %edx
    incl    %ecx
    cmpl    %r14d, %ecx
    jge     .Lmt_chk_done
.Lmt_chk_next:
    incl    %esi
    jmp     .Lmt_chk

.Lmt_chk_done:
    cmpl    %r14d, %ecx
    jl      .Lmt_too_big
    movl    %eax, %r12d             # feasible
    leal    1(%rax), %ebx
    jmp     .Lmt_bs
.Lmt_too_big:
    leal    -1(%rax), %ebp
    jmp     .Lmt_bs

.Lmt_done:
    movl    %r12d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maximumTastiness, .-maximumTastiness

# 自底向上归并排序
# 输入：rdi = 数组, rsi = 临时数组, edx = 长度
# 输出：rax = 指向有序数组
.Ltsort:
    pushq   %rbx
    pushq   %rbp
    movq    %rdi, %r8
    movq    %rsi, %r9
    movl    %edx, %r10d
    movl    $1, %r11d
.Lts_outer:
    cmpl    %r10d, %r11d
    jge     .Lts_finish
    xorl    %edx, %edx
.Lts_run:
    cmpl    %r10d, %edx
    jge     .Lts_pass
    leal    (%rdx,%r11), %ebx
    cmpl    %r10d, %ebx
    jle     .Lts_mid
    movl    %r10d, %ebx
.Lts_mid:
    leal    (%rdx,%r11,2), %ebp
    cmpl    %r10d, %ebp
    jle     .Lts_end
    movl    %r10d, %ebp
.Lts_end:
    movl    %edx, %esi
    movl    %ebx, %edi
.Lts_merge:
    cmpl    %ebx, %esi
    jge     .Lts_right
    cmpl    %ebp, %edi
    jge     .Lts_left
    movl    (%r8,%rsi,4), %eax
    movl    (%r8,%rdi,4), %ecx
    cmpl    %ecx, %eax
    jg      .Lts_take_r
    movl    %eax, (%r9,%rdx,4)
    incl    %esi
    incl    %edx
    jmp     .Lts_merge
.Lts_take_r:
    movl    %ecx, (%r9,%rdx,4)
    incl    %edi
    incl    %edx
    jmp     .Lts_merge
.Lts_left:
    cmpl    %ebx, %esi
    jge     .Lts_run_end
    movl    (%r8,%rsi,4), %eax
    movl    %eax, (%r9,%rdx,4)
    incl    %esi
    incl    %edx
    jmp     .Lts_left
.Lts_right:
    cmpl    %ebp, %edi
    jge     .Lts_run_end
    movl    (%r8,%rdi,4), %eax
    movl    %eax, (%r9,%rdx,4)
    incl    %edi
    incl    %edx
    jmp     .Lts_right
.Lts_run_end:
    movl    %ebp, %edx
    jmp     .Lts_run
.Lts_pass:
    movq    %r8, %rax
    movq    %r9, %r8
    movq    %rax, %r9
    addl    %r11d, %r11d
    jmp     .Lts_outer
.Lts_finish:
    movq    %r8, %rax
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  4
mt_scratch:
    .zero   400020

    .section .note.GNU-stack,"",@progbits
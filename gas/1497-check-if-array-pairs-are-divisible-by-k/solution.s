# LeetCode 1497. Check If Array Pairs Are Divisible by k
# bool canArrange(int *arr, int arrSize, int k)
# 统计每个余数出现的次数：余数 0 必须成对；r 与 k-r 的个数必须相等；
# 若 k 为偶数，余数 k/2 也必须成对。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k

    .text
    .globl  canArrange
    .type   canArrange, @function
canArrange:
    movl    %edx, %r9d              # 保存 k
    leaq    arrange_cnt(%rip), %r8
    xorl    %ecx, %ecx
.Lca_zero:
    cmpl    %r9d, %ecx
    jge     .Lca_count_init
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lca_zero

.Lca_count_init:
    xorl    %ecx, %ecx
.Lca_count:
    cmpl    %esi, %ecx
    jge     .Lca_check_zero
    movl    (%rdi,%rcx,4), %eax
    cltd
    idivl   %r9d
    movl    %edx, %eax              # C 语义下的余数
    testl   %eax, %eax
    jns     .Lca_nonneg
    addl    %r9d, %eax
.Lca_nonneg:
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lca_count

.Lca_check_zero:
    testl   $1, (%r8)
    jnz     .Lca_false
    movl    $1, %ecx
    movl    %r9d, %r10d
    shrl    $1, %r10d               # k / 2
.Lca_half:
    cmpl    %r10d, %ecx
    jge     .Lca_even_check
    movl    %r9d, %eax
    subl    %ecx, %eax              # k - r
    movl    (%r8,%rcx,4), %r11d
    cmpl    (%r8,%rax,4), %r11d
    jne     .Lca_false
    incl    %ecx
    jmp     .Lca_half

.Lca_even_check:
    testl   $1, %r9d
    jnz     .Lca_true
    movl    (%r8,%r10,4), %eax
    testl   $1, %eax
    jnz     .Lca_false
.Lca_true:
    movl    $1, %eax
    ret
.Lca_false:
    xorl    %eax, %eax
    ret
    .size   canArrange, .-canArrange

    .bss
    .align  4
arrange_cnt:
    .zero   400004

    .section .note.GNU-stack,"",@progbits
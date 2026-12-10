# LeetCode 1460. Make Two Arrays Equal by Reversing Subarrays
# bool canBeEqual(int *target, int targetSize, int *arr, int arrSize)
# 只要两个数组包含相同的值（每个值的出现次数一致）就能通过翻转子数组互相转换。
# 用 1..1000 的计数数组比较。
#
# System V AMD64 ABI: rdi = target, esi = targetSize,
#                     rdx = arr, ecx = arrSize

    .text
    .globl  canBeEqual
    .type   canBeEqual, @function
canBeEqual:
    cmpl    %ecx, %esi
    jne     .Lbe_false

    leaq    equal_counts(%rip), %r8
    xorl    %eax, %eax
.Lbe_zero:
    cmpl    $1001, %eax
    jge     .Lbe_count_init
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lbe_zero

.Lbe_count_init:
    xorl    %eax, %eax
.Lbe_add_loop:
    cmpl    %esi, %eax
    jge     .Lbe_sub_init
    movl    (%rdi,%rax,4), %r9d
    incl    (%r8,%r9,4)
    incl    %eax
    jmp     .Lbe_add_loop

.Lbe_sub_init:
    xorl    %eax, %eax
.Lbe_sub_loop:
    cmpl    %ecx, %eax
    jge     .Lbe_check_init
    movl    (%rdx,%rax,4), %r9d
    decl    (%r8,%r9,4)
    incl    %eax
    jmp     .Lbe_sub_loop

.Lbe_check_init:
    xorl    %eax, %eax
.Lbe_check:
    cmpl    $1001, %eax
    jge     .Lbe_true
    cmpl    $0, (%r8,%rax,4)
    jne     .Lbe_false
    incl    %eax
    jmp     .Lbe_check

.Lbe_true:
    movl    $1, %eax
    ret
.Lbe_false:
    xorl    %eax, %eax
    ret
    .size   canBeEqual, .-canBeEqual

    .bss
    .align  4
equal_counts:
    .zero   4004

    .section .note.GNU-stack,"",@progbits
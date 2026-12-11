# LeetCode 2261. K Divisible Elements Subarrays
# int countDistinct(int *nums, int numsSize, int k, int p)
# 枚举所有子数组，用前缀和判断其中能被 p 整除的元素个数，
# 并把子数组哈希后放入集合（开放寻址，冲突时逐元素确认）。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, ecx = p

    .text
    .globl  countDistinct
    .type   countDistinct, @function
countDistinct:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d
    movl    %ecx, %r15d

    leaq    cd_table(%rip), %rdi
    xorl    %eax, %eax
    movl    $262144, %ecx
    cld
    rep stosq

    leaq    cd_pref(%rip), %r11
    movl    $0, (%r11)
    xorl    %ecx, %ecx              # divisible count
    xorl    %r8d, %r8d
.Lcd_pref_loop:
    cmpl    %r13d, %r8d
    jge     .Lcd_pref_done
    movl    (%r12,%r8,4), %eax
    cltd
    idivl   %r15d
    testl   %edx, %edx
    jne     .Lcd_not_div
    incl    %ecx
.Lcd_not_div:
    movl    %ecx, 4(%r11,%r8,4)
    incl    %r8d
    jmp     .Lcd_pref_loop
.Lcd_pref_done:
    leaq    cd_table(%rip), %r10
    xorl    %ebx, %ebx              # distinct count
    xorl    %ebp, %ebp              # start
.Lcd_start_loop:
    cmpl    %r13d, %ebp
    jge     .Lcd_done
    xorl    %r9d, %r9d              # hash of nums[start..end]
    movl    %ebp, %r8d              # end
.Lcd_end_loop:
    cmpl    %r13d, %r8d
    jge     .Lcd_next_start

    leaq    cd_pref(%rip), %r11
    movl    4(%r11,%r8,4), %eax
    subl    (%r11,%rbp,4), %eax
    cmpl    %r14d, %eax
    jg      .Lcd_skip

    movl    (%r12,%r8,4), %eax
    imulq   $1000003, %r9, %r9
    addq    %rax, %r9

    movl    %r8d, %edx
    subl    %ebp, %edx
    incl    %edx                    # length

    movq    %r9, %rax
    andl    $131071, %eax
.Lcd_probe:
    movq    %rax, %rcx
    shlq    $4, %rcx
    addq    %r10, %rcx
    movl    12(%rcx), %esi
    testl   %esi, %esi
    jz      .Lcd_insert
    cmpq    %r9, (%rcx)
    jne     .Lcd_advance
    cmpl    %edx, %esi
    jne     .Lcd_advance

    # 哈希和长度都相同时，逐元素确认是否为同一个子数组
    xorl    %r11d, %r11d
.Lcd_compare:
    cmpl    %edx, %r11d
    jge     .Lcd_skip
    leal    (%rbp,%r11), %esi
    movl    (%r12,%rsi,4), %esi
    movl    8(%rcx), %edi
    addl    %r11d, %edi
    cmpl    (%r12,%rdi,4), %esi
    jne     .Lcd_advance
    incl    %r11d
    jmp     .Lcd_compare

.Lcd_advance:
    incl    %eax
    andl    $131071, %eax
    jmp     .Lcd_probe
.Lcd_insert:
    movq    %r9, (%rcx)
    movl    %ebp, 8(%rcx)
    movl    %edx, 12(%rcx)
    incl    %ebx

.Lcd_skip:
    incl    %r8d
    jmp     .Lcd_end_loop
.Lcd_next_start:
    incl    %ebp
    jmp     .Lcd_start_loop
.Lcd_done:
    movl    %ebx, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   countDistinct, .-countDistinct

    .bss
    .align  8
cd_table:
    .zero   2097152
    .align  4
cd_pref:
    .zero   820

    .section .note.GNU-stack,"",@progbits
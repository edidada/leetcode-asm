# LeetCode 217. Contains Duplicate
# bool containsDuplicate(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 al
# 开放寻址哈希表（2^20 槽位）+ 乘法散列，线性探测检查重复

    .text
    .globl  containsDuplicate
    .type   containsDuplicate, @function
containsDuplicate:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    leaq    cd_used(%rip), %r14
    movq    %r14, %rdi
    movl    $1048576, %ecx
    xorl    %eax, %eax
    rep stosb                       # 清空占用位图
    leaq    cd_keys(%rip), %r15
    xorl    %ebx, %ebx
.Lcd_loop:
    cmpl    %r13d, %ebx
    jge     .Lcd_unique
    movslq  (%r12,%rbx,4), %rax
    movq    %rax, %r8
    movabsq $0x9E3779B97F4A7C15, %r9
    imulq   %r9, %r8
    shrq    $44, %r8                # 高位作为槽位
.Lcd_probe:
    cmpb    $0, (%r14,%r8)
    jne     .Lcd_occupied
    movb    $1, (%r14,%r8)
    movq    %rax, (%r15,%r8,8)
    jmp     .Lcd_next
.Lcd_occupied:
    cmpq    %rax, (%r15,%r8,8)
    je      .Lcd_dup
    incq    %r8
    andq    $1048575, %r8
    jmp     .Lcd_probe
.Lcd_next:
    incl    %ebx
    jmp     .Lcd_loop
.Lcd_dup:
    movl    $1, %eax
    jmp     .Lcd_out
.Lcd_unique:
    xorl    %eax, %eax
.Lcd_out:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   containsDuplicate, .-containsDuplicate

    .bss
    .align  8
cd_used:
    .zero   1048576
cd_keys:
    .zero   8388608

    .section .note.GNU-stack,"",@progbits
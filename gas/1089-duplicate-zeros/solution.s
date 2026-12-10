# LeetCode 1089. Duplicate Zeros
# void duplicateZeros(int *arr, int arrSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = arr, esi = arrSize
# 先统计零的个数得到虚拟写指针，再从后往前搬运并补零

    .text
    .globl  duplicateZeros
    .type   duplicateZeros, @function
duplicateZeros:
    xorl    %eax, %eax              # 零的个数
    xorl    %ecx, %ecx
.Ldz_zcnt:
    cmpl    %esi, %ecx
    jge     .Ldz_z_done
    cmpl    $0, (%rdi,%rcx,4)
    jne     .Ldz_z_next
    incl    %eax
.Ldz_z_next:
    incl    %ecx
    jmp     .Ldz_zcnt
.Ldz_z_done:
    movl    %esi, %r8d
    decl    %r8d
    addl    %eax, %r8d              # 虚拟写指针
    movl    %esi, %ecx
    decl    %ecx                    # 读指针
.Ldz_loop:
    cmpl    $0, %ecx
    jl      .Ldz_done
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %esi, %r8d
    jge     .Ldz_no_write
    movl    %r9d, (%rdi,%r8,4)
.Ldz_no_write:
    decl    %r8d
    testl   %r9d, %r9d
    jnz     .Ldz_next_i
    cmpl    %esi, %r8d
    jge     .Ldz_skip_zero
    movl    $0, (%rdi,%r8,4)        # 补一个零
.Ldz_skip_zero:
    decl    %r8d
.Ldz_next_i:
    decl    %ecx
    jmp     .Ldz_loop
.Ldz_done:
    ret
    .size   duplicateZeros, .-duplicateZeros

    .section .note.GNU-stack,"",@progbits
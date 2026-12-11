# LeetCode 2661. First Completely Painted Row or Column
# int firstCompleteIndex(int *arr, int arrSize, int **mat, int matSize, int *matColSize)
# 值 -> (行, 列) 映射；按 arr 顺序给行列计数，某行/列计数满即返回当前下标。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = mat,
#                     ecx = matSize, r8 = matColSize

    .text
    .globl  firstCompleteIndex
    .type   firstCompleteIndex, @function
firstCompleteIndex:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r15              # arr
    movl    %esi, %ebp              # arrSize
    movq    %rdx, %r12              # mat
    movl    %ecx, %r13d             # rows
    movl    (%r8), %r14d            # cols

    leaq    fi_pos(%rip), %rbx

    # pos[value] = r * cols + c
    xorl    %r8d, %r8d              # r
.Lfi_build_rows:
    cmpl    %r13d, %r8d
    jge     .Lfi_zero_counts
    movq    (%r12,%r8,8), %r9       # 第 r 行
    xorl    %ecx, %ecx              # c
.Lfi_build_cols:
    cmpl    %r14d, %ecx
    jge     .Lfi_next_row
    movl    (%r9,%rcx,4), %eax      # value
    movl    %r8d, %edx
    imull   %r14d, %edx
    addl    %ecx, %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lfi_build_cols
.Lfi_next_row:
    incl    %r8d
    jmp     .Lfi_build_rows

.Lfi_zero_counts:
    leaq    fi_row(%rip), %r8
    leaq    fi_col(%rip), %r9
    xorl    %eax, %eax
.Lfi_zrow:
    cmpl    %r13d, %eax
    jge     .Lfi_zcol_setup
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lfi_zrow
.Lfi_zcol_setup:
    xorl    %eax, %eax
.Lfi_zcol:
    cmpl    %r14d, %eax
    jge     .Lfi_scan_setup
    movl    $0, (%r9,%rax,4)
    incl    %eax
    jmp     .Lfi_zcol

.Lfi_scan_setup:
    xorl    %r10d, %r10d            # arr 下标
.Lfi_scan:
    cmpl    %ebp, %r10d
    jge     .Lfi_not_found
    movl    (%r15,%r10,4), %eax     # value
    movl    (%rbx,%rax,4), %eax     # p = r*cols+c
    xorl    %edx, %edx
    divl    %r14d                   # eax = r, edx = c
    movl    %eax, %ecx              # r
    movl    %edx, %r11d             # c

    movl    (%r8,%rcx,4), %edi
    incl    %edi
    movl    %edi, (%r8,%rcx,4)
    cmpl    %r14d, %edi
    je      .Lfi_found

    movl    (%r9,%r11,4), %edi
    incl    %edi
    movl    %edi, (%r9,%r11,4)
    cmpl    %r13d, %edi
    je      .Lfi_found

    incl    %r10d
    jmp     .Lfi_scan

.Lfi_found:
    movl    %r10d, %eax
    jmp     .Lfi_ret
.Lfi_not_found:
    movl    $-1, %eax
.Lfi_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   firstCompleteIndex, .-firstCompleteIndex

    .bss
    .align  4
fi_pos:
    .zero   400008
fi_row:
    .zero   400020
fi_col:
    .zero   400020

    .section .note.GNU-stack,"",@progbits
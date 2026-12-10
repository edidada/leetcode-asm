# LeetCode 1122. Relative Sort Array
# int *relativeSortArray(int *arr1, int arr1Size, int *arr2, int arr2Size,
#                        int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = arr1, esi = arr1Size, rdx = arr2, ecx = arr2Size, r8 = returnSize
# 先统计 arr1 各值次数，按 arr2 顺序输出，剩余值按升序输出

    .text
    .globl  relativeSortArray
    .type   relativeSortArray, @function
relativeSortArray:
    leaq    relative_sort_count(%rip), %r9
    xorl    %eax, %eax
.Lrsa_clear:
    cmpl    $1001, %eax
    jge     .Lrsa_count_init
    movl    $0, (%r9,%rax,4)
    incl    %eax
    jmp     .Lrsa_clear
.Lrsa_count_init:
    xorl    %r10d, %r10d
.Lrsa_count:
    cmpl    %esi, %r10d
    jge     .Lrsa_emit2_init
    movl    (%rdi,%r10,4), %eax
    incl    (%r9,%rax,4)
    incl    %r10d
    jmp     .Lrsa_count
.Lrsa_emit2_init:
    leaq    relative_sort_result(%rip), %r11
    xorl    %r10d, %r10d            # 输出下标
    xorl    %edi, %edi              # arr2 下标（rdi 已用完）
.Lrsa_emit2:
    cmpl    %ecx, %edi
    jge     .Lrsa_emit_rest_init
    movl    (%rdx,%rdi,4), %esi     # v = arr2[i]
    movl    (%r9,%rsi,4), %eax      # count[v]
    movl    $0, (%r9,%rsi,4)
.Lrsa_emit_same:
    testl   %eax, %eax
    jz      .Lrsa_next_arr2
    movl    %esi, (%r11,%r10,4)
    incl    %r10d
    decl    %eax
    jmp     .Lrsa_emit_same
.Lrsa_next_arr2:
    incl    %edi
    jmp     .Lrsa_emit2
.Lrsa_emit_rest_init:
    xorl    %eax, %eax              # 值 0..1000
.Lrsa_emit_rest:
    cmpl    $1001, %eax
    jge     .Lrsa_done
    movl    (%r9,%rax,4), %esi
    testl   %esi, %esi
    jz      .Lrsa_next_rest
.Lrsa_emit_rest_value:
    movl    %eax, (%r11,%r10,4)
    incl    %r10d
    decl    %esi
    jnz     .Lrsa_emit_rest_value
.Lrsa_next_rest:
    incl    %eax
    jmp     .Lrsa_emit_rest
.Lrsa_done:
    movl    %r10d, (%r8)
    movq    %r11, %rax
    ret
    .size   relativeSortArray, .-relativeSortArray

    .bss
    .align  4
relative_sort_count:
    .zero   4004
relative_sort_result:
    .zero   4000

    .section .note.GNU-stack,"",@progbits
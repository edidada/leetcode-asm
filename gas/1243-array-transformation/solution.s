# LeetCode 1243. Array Transformation
# int *transformArray(int *arr, int arrSize, int *returnSize)
# 每天同时更新：比相邻元素都小的元素加一，比相邻元素都大的元素减一。
# 使用两个静态缓冲区交替读写，直到某一天没有元素发生变化。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = returnSize

    .text
    .globl  transformArray
    .type   transformArray, @function
transformArray:
    pushq   %r12
    movl    %esi, %r12d             # n
    movq    %rdx, %r10              # returnSize
    leaq    transform_buf1(%rip), %r8
    leaq    transform_buf2(%rip), %r9

    xorl    %ecx, %ecx
.Lta_copy:
    cmpl    %r12d, %ecx
    jge     .Lta_outer
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lta_copy

.Lta_outer:
    xorl    %r11d, %r11d            # 本天是否发生变化
    testl   %r12d, %r12d
    jle     .Lta_done

    # 两端元素不会变化，直接复制
    movl    (%r8), %eax
    movl    %eax, (%r9)
    movl    %r12d, %ecx
    decl    %ecx
    movl    (%r8,%rcx,4), %eax
    movl    %eax, (%r9,%rcx,4)

    movl    $1, %ecx
.Lta_inner:
    movl    %ecx, %eax
    incl    %eax
    cmpl    %r12d, %eax
    jge     .Lta_inner_done

    movl    (%r8,%rcx,4), %eax              # 当前值
    movl    -4(%r8,%rcx,4), %edx            # 左邻居
    movl    4(%r8,%rcx,4), %esi             # 右邻居

    cmpl    %edx, %eax
    jge     .Lta_check_dec
    cmpl    %esi, %eax
    jge     .Lta_store
    incl    %eax
    movl    $1, %r11d
    jmp     .Lta_store

.Lta_check_dec:
    cmpl    %edx, %eax
    jle     .Lta_store
    cmpl    %esi, %eax
    jle     .Lta_store
    decl    %eax
    movl    $1, %r11d

.Lta_store:
    movl    %eax, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lta_inner

.Lta_inner_done:
    xchgq   %r8, %r9
    testl   %r11d, %r11d
    jnz     .Lta_outer

.Lta_done:
    movl    %r12d, (%r10)
    movq    %r8, %rax
    popq    %r12
    ret
    .size   transformArray, .-transformArray

    .bss
    .align  4
transform_buf1:
    .zero   1024
transform_buf2:
    .zero   1024

    .section .note.GNU-stack,"",@progbits
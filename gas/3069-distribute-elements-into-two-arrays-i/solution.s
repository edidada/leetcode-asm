# LeetCode 3069. Distribute Elements Into Two Arrays I
# int *resultArray(int *nums, int numsSize, int *returnSize)
# 按规则把元素追加到 arr1 或 arr2，最后把 arr1、arr2 拼接进静态结果数组。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  resultArray
    .type   resultArray, @function
resultArray:
    pushq   %rbx
    movq    %rdx, %rbx              # returnSize
    leaq    result_array(%rip), %r8 # arr1
    leaq    arr2_buf(%rip), %r9     # arr2

    cmpl    $2, %esi
    jge     .Lra_start
    # 长度不足 2 时直接复制
    xorl    %ecx, %ecx
.Lra_copy_short:
    cmpl    %esi, %ecx
    jge     .Lra_short_done
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lra_copy_short
.Lra_short_done:
    movl    %esi, (%rbx)
    movq    %r8, %rax
    popq    %rbx
    ret

.Lra_start:
    movl    (%rdi), %eax
    movl    %eax, (%r8)
    movl    4(%rdi), %eax
    movl    %eax, (%r9)
    movl    $1, %ecx                # n1
    movl    $1, %edx                # n2
    movl    $2, %r10d               # i = 2

.Lra_loop:
    cmpl    %esi, %r10d
    jge     .Lra_concat
    movl    -4(%r8,%rcx,4), %eax    # arr1 末尾
    movl    -4(%r9,%rdx,4), %r11d   # arr2 末尾
    cmpl    %r11d, %eax
    jle     .Lra_to_arr2

    movl    (%rdi,%r10,4), %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lra_next

.Lra_to_arr2:
    movl    (%rdi,%r10,4), %eax
    movl    %eax, (%r9,%rdx,4)
    incl    %edx

.Lra_next:
    incl    %r10d
    jmp     .Lra_loop

.Lra_concat:
    xorl    %r10d, %r10d
.Lra_copy_arr2:
    cmpl    %edx, %r10d
    jge     .Lra_concat_done
    movl    (%r9,%r10,4), %eax
    leal    (%rcx,%r10), %r11d
    movl    %eax, (%r8,%r11,4)
    incl    %r10d
    jmp     .Lra_copy_arr2

.Lra_concat_done:
    addl    %edx, %ecx
    movl    %ecx, (%rbx)
    movq    %r8, %rax
    popq    %rbx
    ret
    .size   resultArray, .-resultArray

    .bss
    .align  4
result_array:
    .zero   4096
arr2_buf:
    .zero   4096

    .section .note.GNU-stack,"",@progbits
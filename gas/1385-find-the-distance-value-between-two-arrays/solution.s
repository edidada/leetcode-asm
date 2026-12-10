# LeetCode 1385. Find the Distance Value Between Two Arrays
# int findTheDistanceValue(int *arr1, int arr1Size, int *arr2, int arr2Size, int d)
# 对 arr1 的每个元素，检查是否与 arr2 的所有元素都满足 |a-b| > d。
#
# System V AMD64 ABI: rdi = arr1, esi = arr1Size, rdx = arr2,
#                     ecx = arr2Size, r8d = d

    .text
    .globl  findTheDistanceValue
    .type   findTheDistanceValue, @function
findTheDistanceValue:
    pushq   %rbx
    xorl    %eax, %eax              # count
    xorl    %r9d, %r9d              # i
.Ldv_outer:
    cmpl    %esi, %r9d
    jge     .Ldv_done
    movl    (%rdi,%r9,4), %r10d
    xorl    %r11d, %r11d            # j
.Ldv_inner:
    cmpl    %ecx, %r11d
    jge     .Ldv_good
    movl    %r10d, %ebx
    subl    (%rdx,%r11,4), %ebx
    cmpl    %r8d, %ebx
    jg      .Ldv_next_j
    negl    %ebx
    cmpl    %r8d, %ebx
    jg      .Ldv_next_j
    jmp     .Ldv_next_i
.Ldv_next_j:
    incl    %r11d
    jmp     .Ldv_inner
.Ldv_good:
    incl    %eax
.Ldv_next_i:
    incl    %r9d
    jmp     .Ldv_outer
.Ldv_done:
    popq    %rbx
    ret
    .size   findTheDistanceValue, .-findTheDistanceValue

    .section .note.GNU-stack,"",@progbits
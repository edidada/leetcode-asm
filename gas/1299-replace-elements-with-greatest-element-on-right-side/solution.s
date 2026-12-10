# LeetCode 1299. Replace Elements with Greatest Element on Right Side
# int *replaceElements(int *arr, int arrSize, int *returnSize)
# 从右往左扫描，用 max_right 保存当前元素右侧的最大值；
# 先把当前位置改成 max_right，再更新 max_right。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = returnSize

    .text
    .globl  replaceElements
    .type   replaceElements, @function
replaceElements:
    movl    %esi, %eax
    movl    %eax, (%rdx)            # returnSize = arrSize
    cmpl    $0, %esi
    jle     .Lre_done

    leal    -1(%rsi), %ecx          # i = n - 1
    movl    $-1, %r8d               # max_right = -1
.Lre_loop:
    testl   %ecx, %ecx
    js      .Lre_done
    movl    (%rdi,%rcx,4), %r9d
    movl    %r8d, (%rdi,%rcx,4)
    cmpl    %r8d, %r9d
    jle     .Lre_next
    movl    %r9d, %r8d
.Lre_next:
    decl    %ecx
    jmp     .Lre_loop

.Lre_done:
    movq    %rdi, %rax
    ret
    .size   replaceElements, .-replaceElements

    .section .note.GNU-stack,"",@progbits
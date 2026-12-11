# LeetCode 2562. Find the Array Concatenation Value
# long long findTheArrayConcVal(int *nums, int numsSize)
# 双指针从两端取数，把两个数的十进制表示拼接后累加。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  findTheArrayConcVal
    .type   findTheArrayConcVal, @function
findTheArrayConcVal:
    xorl    %r8d, %r8d              # result
    xorl    %r9d, %r9d              # left index
    leal    -1(%rsi), %r10d         # right index

.Lfc_loop:
    cmpl    %r10d, %r9d
    jge     .Lfc_middle
    movq    $10, %r11               # 10 ^ (right 的位数)
    movl    (%rdi,%r10,4), %ecx
.Lfc_digits:
    cmpl    $10, %ecx
    jb      .Lfc_digits_done
    movl    %ecx, %eax
    xorl    %edx, %edx
    movl    $10, %esi
    divl    %esi
    movl    %eax, %ecx
    imulq   $10, %r11, %r11
    jmp     .Lfc_digits

.Lfc_digits_done:
    movl    (%rdi,%r9,4), %eax
    imulq   %r11, %rax
    movl    (%rdi,%r10,4), %ecx
    addq    %rcx, %rax
    addq    %rax, %r8
    incl    %r9d
    decl    %r10d
    jmp     .Lfc_loop

.Lfc_middle:
    jne     .Lfc_done               # left > right
    movl    (%rdi,%r9,4), %eax
    addq    %rax, %r8

.Lfc_done:
    movq    %r8, %rax
    ret
    .size   findTheArrayConcVal, .-findTheArrayConcVal

    .section .note.GNU-stack,"",@progbits
# LeetCode 2160. Minimum Sum of Four Digit Number After Splitting Digits
# int minimumSum(int num)
# 取出四个数字并升序排序，把较小的两个放在十位、较大的两个放在个位。
#
# System V AMD64 ABI: edi = num, 返回值 eax

    .text
    .globl  minimumSum
    .type   minimumSum, @function
minimumSum:
    subq    $16, %rsp
    movl    %edi, %eax
    xorl    %ecx, %ecx
    movl    $10, %r8d
.Lms_extract:
    xorl    %edx, %edx
    divl    %r8d
    movl    %edx, (%rsp,%rcx,4)
    incl    %ecx
    testl   %eax, %eax
    jnz     .Lms_extract

    movl    $1, %ecx                # 对四个数字做插入排序
.Lms_sort:
    cmpl    $4, %ecx
    jge     .Lms_build
    movl    (%rsp,%rcx,4), %eax
    movl    %ecx, %edx
.Lms_shift:
    testl   %edx, %edx
    jz      .Lms_place
    movl    -4(%rsp,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lms_place
    movl    %r8d, (%rsp,%rdx,4)
    decl    %edx
    jmp     .Lms_shift
.Lms_place:
    movl    %eax, (%rsp,%rdx,4)
    incl    %ecx
    jmp     .Lms_sort

.Lms_build:
    movl    (%rsp), %eax            # 最小两个数字作十位
    addl    4(%rsp), %eax
    imull   $10, %eax, %eax
    addl    8(%rsp), %eax           # 另外两个作个位
    addl    12(%rsp), %eax
    addq    $16, %rsp
    ret
    .size   minimumSum, .-minimumSum

    .section .note.GNU-stack,"",@progbits
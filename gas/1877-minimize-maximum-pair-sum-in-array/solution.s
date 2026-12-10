# LeetCode 1877. Minimize Maximum Pair Sum in Array
# int minPairSum(int *nums, int numsSize)
# 升序排序后，把最小元素与最大元素配对、次小与次大配对，
# 所有配对和中的最大值即为答案。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minPairSum
    .type   minPairSum, @function
minPairSum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdi, %r12
    movl    %esi, %r14d

    movq    %r12, %rdi
    movl    %r14d, %esi
    call    .Lhs_sort

    xorl    %ebx, %ebx              # 最大配对和
    xorl    %ecx, %ecx
    movl    %r14d, %r13d
    shrl    $1, %r13d
.Lmp_loop:
    cmpl    %r13d, %ecx
    jge     .Lmp_done
    movl    (%r12,%rcx,4), %eax
    leal    -1(%r14), %edx
    subl    %ecx, %edx
    addl    (%r12,%rdx,4), %eax
    cmpl    %ebx, %eax
    jle     .Lmp_next
    movl    %eax, %ebx
.Lmp_next:
    incl    %ecx
    jmp     .Lmp_loop

.Lmp_done:
    movl    %ebx, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minPairSum, .-minPairSum

# heapsort: rdi = int 数组, esi = 长度
.Lhs_sort:
    cmpl    $1, %esi
    jle     .Lhs_ret
    movl    %esi, %r8d
    sarl    $1, %r8d
    decl    %r8d
.Lhs_build:
    testl   %r8d, %r8d
    js      .Lhs_built
    movl    %r8d, %r9d
    movl    %esi, %r10d
    call    .Lhs_sift
    decl    %r8d
    jmp     .Lhs_build
.Lhs_built:
    movl    %esi, %r8d
    decl    %r8d
.Lhs_extract:
    testl   %r8d, %r8d
    jle     .Lhs_ret
    movl    (%rdi), %eax
    movl    (%rdi,%r8,4), %ecx
    movl    %ecx, (%rdi)
    movl    %eax, (%rdi,%r8,4)
    xorl    %r9d, %r9d
    movl    %r8d, %r10d
    call    .Lhs_sift
    decl    %r8d
    jmp     .Lhs_extract
.Lhs_ret:
    ret

# 下沉：r9d = 根, r10d = 元素个数
.Lhs_sift:
    leal    1(%r9,%r9), %eax
.Lhs_sift_loop:
    cmpl    %r10d, %eax
    jge     .Lhs_sift_done
    leal    1(%rax), %ecx
    cmpl    %r10d, %ecx
    jge     .Lhs_no_right
    movl    (%rdi,%rax,4), %edx
    cmpl    (%rdi,%rcx,4), %edx
    jge     .Lhs_no_right
    movl    %ecx, %eax
.Lhs_no_right:
    movl    (%rdi,%r9,4), %edx
    cmpl    (%rdi,%rax,4), %edx
    jge     .Lhs_sift_done
    movl    (%rdi,%rax,4), %r11d
    movl    %r11d, (%rdi,%r9,4)
    movl    %edx, (%rdi,%rax,4)
    movl    %eax, %r9d
    leal    1(%r9,%r9), %eax
    jmp     .Lhs_sift_loop
.Lhs_sift_done:
    ret

    .section .note.GNU-stack,"",@progbits
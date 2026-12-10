# LeetCode 1887. Reduction Operations to Make the Array Elements Equal
# int reductionOperations(int *nums, int numsSize)
# 升序排序后，每个元素需要经过它下面所有不同的取值层级才能变成最小值。
# 扫描相邻元素，每出现一个新的不同值，层级数加一；把当前层级累加到答案。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  reductionOperations
    .type   reductionOperations, @function
reductionOperations:
    pushq   %r12
    pushq   %r13

    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lhs_sort

    xorl    %eax, %eax              # 操作总数
    xorl    %ecx, %ecx              # 当前层级
    movl    $1, %edx                # i
.Lro_loop:
    cmpl    %r13d, %edx
    jge     .Lro_done
    movl    -4(%r12,%rdx,4), %r8d
    cmpl    (%r12,%rdx,4), %r8d
    je      .Lro_same
    incl    %ecx
.Lro_same:
    addl    %ecx, %eax
    incl    %edx
    jmp     .Lro_loop

.Lro_done:
    popq    %r13
    popq    %r12
    ret
    .size   reductionOperations, .-reductionOperations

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
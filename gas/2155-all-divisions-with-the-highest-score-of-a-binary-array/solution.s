# LeetCode 2155. All Divisions With the Highest Score of a Binary Array
# int *maxScoreIndices(int *nums, int numsSize, int *returnSize)
# score(i) 等于左侧 0 的个数加右侧 1 的个数。
# 先求最大分数，再收集所有取得最大分数的下标。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  maxScoreIndices
    .type   maxScoreIndices, @function
maxScoreIndices:
    pushq   %rbx
    pushq   %r12

    xorl    %r8d, %r8d              # 1 的总数
    xorl    %ecx, %ecx
.Lms_count:
    cmpl    %esi, %ecx
    jge     .Lms_pass1_init
    addl    (%rdi,%rcx,4), %r8d
    incl    %ecx
    jmp     .Lms_count

.Lms_pass1_init:
    xorl    %r9d, %r9d              # 左侧 0 的个数
    xorl    %r10d, %r10d            # 左侧 1 的个数
    movl    $-1, %r11d              # 最大分数
    xorl    %ecx, %ecx

.Lms_pass1:
    cmpl    %esi, %ecx
    jg      .Lms_pass1_done
    movl    %r8d, %eax
    subl    %r10d, %eax             # 右侧 1 = 总数 - 左侧 1
    addl    %r9d, %eax
    cmpl    %r11d, %eax
    cmovg   %eax, %r11d

    cmpl    %esi, %ecx
    jge     .Lms_pass1_done
    movl    (%rdi,%rcx,4), %eax
    testl   %eax, %eax
    jnz     .Lms_one
    incl    %r9d
    jmp     .Lms_pass1_next
.Lms_one:
    incl    %r10d
.Lms_pass1_next:
    incl    %ecx
    jmp     .Lms_pass1

.Lms_pass1_done:
    leaq    score_result(%rip), %rbx
    xorl    %r9d, %r9d
    xorl    %r10d, %r10d
    xorl    %r12d, %r12d            # 结果个数
    xorl    %ecx, %ecx

.Lms_pass2:
    cmpl    %esi, %ecx
    jg      .Lms_pass2_done
    movl    %r8d, %eax
    subl    %r10d, %eax
    addl    %r9d, %eax
    cmpl    %r11d, %eax
    jne     .Lms_pass2_next
    movl    %ecx, (%rbx,%r12,4)
    incl    %r12d

.Lms_pass2_next:
    cmpl    %esi, %ecx
    jge     .Lms_pass2_done
    movl    (%rdi,%rcx,4), %eax
    testl   %eax, %eax
    jnz     .Lms_p2_one
    incl    %r9d
    jmp     .Lms_p2_inc
.Lms_p2_one:
    incl    %r10d
.Lms_p2_inc:
    incl    %ecx
    jmp     .Lms_pass2

.Lms_pass2_done:
    movl    %r12d, (%rdx)
    movq    %rbx, %rax
    popq    %r12
    popq    %rbx
    ret
    .size   maxScoreIndices, .-maxScoreIndices

    .bss
    .align  4
score_result:
    .zero   400004

    .section .note.GNU-stack,"",@progbits
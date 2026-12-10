# LeetCode 1313. Decompress Run-Length Encoded List
# int *decompressRLElist(int *nums, int numsSize, int *returnSize)
# nums 中每两个数为一组 (freq, val)，把 val 重复 freq 次写入结果。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  decompressRLElist
    .type   decompressRLElist, @function
decompressRLElist:
    movq    %rdx, %r10              # 保存 returnSize 指针
    leaq    decompress_buffer(%rip), %r8
    xorl    %eax, %eax              # 输出下标
    xorl    %ecx, %ecx              # 输入下标

.Ldr_loop:
    cmpl    %esi, %ecx
    jge     .Ldr_done
    movl    (%rdi,%rcx,4), %edx             # freq
    movl    4(%rdi,%rcx,4), %r9d            # val
.Ldr_emit:
    testl   %edx, %edx
    jz      .Ldr_next
    movl    %r9d, (%r8,%rax,4)
    incl    %eax
    decl    %edx
    jmp     .Ldr_emit
.Ldr_next:
    addl    $2, %ecx
    jmp     .Ldr_loop

.Ldr_done:
    movl    %eax, (%r10)
    movq    %r8, %rax
    ret
    .size   decompressRLElist, .-decompressRLElist

    .bss
    .align  4
decompress_buffer:
    .zero   40000

    .section .note.GNU-stack,"",@progbits
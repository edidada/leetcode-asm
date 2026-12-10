# LeetCode 1860. Incremental Memory Leak
# int *memLeak(int memory1, int memory2, int *returnSize)
# 按秒模拟：第 i 秒把 i 位分配给剩余内存较多的内存条，
# 相等时分配给 memory1。两块都分配不下时返回当前状态。
#
# System V AMD64 ABI: edi = memory1, esi = memory2, rdx = returnSize

    .text
    .globl  memLeak
    .type   memLeak, @function
memLeak:
    leaq    ml_result(%rip), %r8
    movl    %edi, %eax              # memory1
    movl    %esi, %ecx              # memory2
    movl    $1, %r9d                # 当前秒数

.Lml_loop:
    cmpl    %ecx, %eax
    jl      .Lml_try_second
    cmpl    %r9d, %eax
    jl      .Lml_done
    subl    %r9d, %eax
    jmp     .Lml_next
.Lml_try_second:
    cmpl    %r9d, %ecx
    jl      .Lml_done
    subl    %r9d, %ecx
.Lml_next:
    incl    %r9d
    jmp     .Lml_loop

.Lml_done:
    movl    %eax, (%r8)
    movl    %ecx, 4(%r8)
    movl    %r9d, 8(%r8)
    movl    $3, (%rdx)
    movq    %r8, %rax
    ret
    .size   memLeak, .-memLeak

    .bss
    .align  4
ml_result:
    .zero   12

    .section .note.GNU-stack,"",@progbits
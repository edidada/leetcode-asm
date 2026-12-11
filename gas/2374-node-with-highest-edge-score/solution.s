# LeetCode 2374. Node With Highest Edge Score
# int edgeScore(int *edges, int edgesSize)
# edgeScore[i] 等于所有满足 edges[j] == i 的下标 j 之和。
# 直接用 64 位数组累加，再扫描找最大值；相等时保留更小的下标。
#
# System V AMD64 ABI: rdi = edges, esi = edgesSize, 返回值 eax

    .text
    .globl  edgeScore
    .type   edgeScore, @function
edgeScore:
    leaq    es_score(%rip), %r8
    movl    %esi, %r9d
    xorl    %ecx, %ecx
.Les_zero:
    cmpl    %r9d, %ecx
    jge     .Les_zero_done
    movq    $0, (%r8,%rcx,8)
    incl    %ecx
    jmp     .Les_zero
.Les_zero_done:
    xorl    %ecx, %ecx
.Les_sum:
    cmpl    %esi, %ecx
    jge     .Les_find
    movl    (%rdi,%rcx,4), %eax     # node = edges[i]
    addq    %rcx, (%r8,%rax,8)      # score[node] += i
    incl    %ecx
    jmp     .Les_sum
.Les_find:
    xorl    %edx, %edx              # best index
    movq    (%r8), %r10             # best score
    movl    $1, %ecx
.Les_scan:
    cmpl    %esi, %ecx
    jge     .Les_done
    movq    (%r8,%rcx,8), %rax
    cmpq    %r10, %rax
    jle     .Les_next
    movq    %rax, %r10
    movl    %ecx, %edx
.Les_next:
    incl    %ecx
    jmp     .Les_scan
.Les_done:
    movl    %edx, %eax
    ret
    .size   edgeScore, .-edgeScore

    .bss
    .align  8
es_score:
    .zero   800000

    .section .note.GNU-stack,"",@progbits
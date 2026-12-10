# LeetCode 2200. Find All K-Distant Indices in an Array
# int *findKDistantIndices(int *nums, int numsSize, int key, int k,
#                          int *returnSize)
# 先记录所有等于 key 的下标，再对每个下标 i 用双指针找到最近的 key 位置，
# 若它落在 [i-k, i+k] 内，则 i 是 k-distant 下标。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = key, ecx = k,
#                     r8 = returnSize

    .text
    .globl  findKDistantIndices
    .type   findKDistantIndices, @function
findKDistantIndices:
    pushq   %rbx
    pushq   %r12

    movq    %r8, %r10               # returnSize
    movl    %ecx, %r11d             # k
    leaq    kd_keypos(%rip), %r9
    leaq    kd_out(%rip), %r12

    xorl    %eax, %eax              # m = 0
    xorl    %r8d, %r8d              # i = 0
.Lkd_scan:
    cmpl    %esi, %r8d
    jge     .Lkd_scanned
    cmpl    %edx, (%rdi,%r8,4)
    jne     .Lkd_scan_next
    movl    %r8d, (%r9,%rax,4)
    incl    %eax
.Lkd_scan_next:
    incl    %r8d
    jmp     .Lkd_scan

.Lkd_scanned:
    xorl    %ecx, %ecx              # j
    xorl    %r8d, %r8d              # 输出个数
    xorl    %ebx, %ebx              # i
.Lkd_emit:
    cmpl    %esi, %ebx
    jge     .Lkd_done
.Lkd_wj:
    cmpl    %eax, %ecx
    jge     .Lkd_wj_done
    movl    (%r9,%rcx,4), %edx      # 最近 key 的位置
    movl    %ebx, %edi
    subl    %r11d, %edi             # i - k
    cmpl    %edi, %edx
    jge     .Lkd_wj_done
    incl    %ecx
    jmp     .Lkd_wj
.Lkd_wj_done:
    cmpl    %eax, %ecx
    jge     .Lkd_next_i
    movl    (%r9,%rcx,4), %edx
    movl    %ebx, %edi
    addl    %r11d, %edi             # i + k
    cmpl    %edi, %edx
    jg      .Lkd_next_i
    movl    %ebx, (%r12,%r8,4)
    incl    %r8d
.Lkd_next_i:
    incl    %ebx
    jmp     .Lkd_emit

.Lkd_done:
    movl    %r8d, (%r10)
    movq    %r12, %rax
    popq    %r12
    popq    %rbx
    ret
    .size   findKDistantIndices, .-findKDistantIndices

    .bss
    .align  4
kd_keypos:
    .zero   400000
kd_out:
    .zero   400000

    .section .note.GNU-stack,"",@progbits
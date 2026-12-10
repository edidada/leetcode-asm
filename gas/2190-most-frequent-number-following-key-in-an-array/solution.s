# LeetCode 2190. Most Frequent Number Following Key In an Array
# int mostFrequent(int *nums, int numsSize, int key)
# 遍历数组，当 nums[i] 等于 key 时统计 nums[i+1] 的出现次数，
# 返回出现次数最多的后继值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = key

    .text
    .globl  mostFrequent
    .type   mostFrequent, @function
mostFrequent:
    leaq    follow_count(%rip), %r8
    xorl    %ecx, %ecx
.Lmf_clear:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $1001, %ecx
    jl      .Lmf_clear

    xorl    %r9d, %r9d              # 最大次数
    xorl    %r10d, %r10d            # 最大次数对应的值
    xorl    %ecx, %ecx              # i
.Lmf_scan:
    leal    1(%rcx), %eax
    cmpl    %esi, %eax
    jge     .Lmf_done
    cmpl    %edx, (%rdi,%rcx,4)
    jne     .Lmf_next
    movl    4(%rdi,%rcx,4), %eax
    incl    (%r8,%rax,4)
    movl    (%r8,%rax,4), %r11d
    cmpl    %r9d, %r11d
    jle     .Lmf_next
    movl    %r11d, %r9d
    movl    %eax, %r10d
.Lmf_next:
    incl    %ecx
    jmp     .Lmf_scan

.Lmf_done:
    movl    %r10d, %eax
    ret
    .size   mostFrequent, .-mostFrequent

    .bss
    .align  4
follow_count:
    .zero   4004

    .section .note.GNU-stack,"",@progbits
# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3507. Minimum Pair Removal to Sort Array I
    # int minimumPairRemoval(int *nums, int numsSize)
    # 反复模拟：每次挑和最小的相邻对（并列取最左）合并，直到数组非递减，统计操作次数。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
mp_buf:
    .zero 64 * 4
    .text
    .globl minimumPairRemoval
minimumPairRemoval:
    leaq mp_buf(%rip), %r8
    xorl %ecx, %ecx
.LminimumPairRemovalcopy:
    cmpl %esi, %ecx
    jge .LminimumPairRemovalloop_setup
    movl (%rdi,%rcx,4), %eax
    movl %eax, (%r8,%rcx,4)
    incl %ecx
    jmp .LminimumPairRemovalcopy
.LminimumPairRemovalloop_setup:
    xorl %r9d, %r9d
.LminimumPairRemovalloop:
    cmpl $1, %esi
    jle .LminimumPairRemovaldone
    xorl %ecx, %ecx
.LminimumPairRemovalsorted_chk:
    movl %esi, %edx
    decl %edx
    cmpl %edx, %ecx
    jge .LminimumPairRemovaldone
    movl 4(%r8,%rcx,4), %eax
    cmpl (%r8,%rcx,4), %eax
    jl .LminimumPairRemovalpick
    incl %ecx
    jmp .LminimumPairRemovalsorted_chk
.LminimumPairRemovalpick:
    movl (%r8), %ecx
    addl 4(%r8), %ecx
    xorl %edx, %edx
    movl $1, %r11d
.LminimumPairRemovalfind_min:
    movl %esi, %eax
    decl %eax
    cmpl %eax, %r11d
    jge .LminimumPairRemovalmerge
    movl (%r8,%r11,4), %eax
    addl 4(%r8,%r11,4), %eax
    cmpl %ecx, %eax
    jge .LminimumPairRemovalfind_next
    movl %eax, %ecx
    movl %r11d, %edx
.LminimumPairRemovalfind_next:
    incl %r11d
    jmp .LminimumPairRemovalfind_min
.LminimumPairRemovalmerge:
    movl %ecx, (%r8,%rdx,4)
    movl %edx, %r11d
    incl %r11d
.LminimumPairRemovalshift:
    movl %esi, %eax
    decl %eax
    cmpl %eax, %r11d
    jge .LminimumPairRemovalshift_done
    movl 4(%r8,%r11,4), %eax
    movl %eax, (%r8,%r11,4)
    incl %r11d
    jmp .LminimumPairRemovalshift
.LminimumPairRemovalshift_done:
    decl %esi
    incl %r9d
    jmp .LminimumPairRemovalloop
.LminimumPairRemovaldone:
    movl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits


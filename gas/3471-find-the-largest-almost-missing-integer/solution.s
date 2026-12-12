# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3471. Find the Largest Almost Missing Integer
    # int largestInteger(int *nums, int numsSize, int k)
    # Count in how many distinct length-k subarrays every value occurs.
    # A value is almost missing when that count is exactly one.
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, return value eax
    .bss
    .balign 4
al_count:
    .zero 64 * 4
al_seen:
    .zero 64 * 1
    .text
    .globl largestInteger
largestInteger:
    leaq al_count(%rip), %r8
    leaq al_seen(%rip), %r9
    xorl %eax, %eax
.LlargestIntegerzero_count:
    cmpl $64, %eax
    jge .LlargestIntegerzero_done
    movl $0, (%r8,%rax,4)
    movb $0, (%r9,%rax,1)
    incl %eax
    jmp .LlargestIntegerzero_count
.LlargestIntegerzero_done:
    # number of windows = max(0, n - k + 1)
    movl %esi, %r10d
    subl %edx, %r10d
    incl %r10d
    jle .LlargestIntegernone
    xorl %ecx, %ecx  # window start
.LlargestIntegerwindow:
    cmpl %r10d, %ecx
    jge .LlargestIntegerscan
    # clear seen for 0..50
    xorl %eax, %eax
.LlargestIntegerclear_seen:
    cmpl $63, %eax
    jg .LlargestIntegerseen_cleared
    movb $0, (%r9,%rax,1)
    incl %eax
    jmp .LlargestIntegerclear_seen
.LlargestIntegerseen_cleared:
    leal (%rcx,%rdx,1), %r11d  # window end (exclusive)
    movl %ecx, %eax
.LlargestIntegerinner:
    cmpl %r11d, %eax
    jge .LlargestIntegerwindow_done
    movslq (%rdi,%rax,4), %rsi
    cmpb $0, (%r9,%rsi,1)
    jne .LlargestIntegerinner_next
    movb $1, (%r9,%rsi,1)
    incl (%r8,%rsi,4)
.LlargestIntegerinner_next:
    incl %eax
    jmp .LlargestIntegerinner
.LlargestIntegerwindow_done:
    incl %ecx
    jmp .LlargestIntegerwindow
.LlargestIntegerscan:
    movl $50, %eax
.LlargestIntegerscan_loop:
    cmpl $0, %eax
    jl .LlargestIntegernone
    cmpl $1, (%r8,%rax,4)
    je .LlargestIntegerout
    decl %eax
    jmp .LlargestIntegerscan_loop
.LlargestIntegernone:
    movl $-1, %eax
.LlargestIntegerout:
    ret
    .section .note.GNU-stack,"",@progbits


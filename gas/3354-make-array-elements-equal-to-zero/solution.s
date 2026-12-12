# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3354. Make Array Elements Equal to Zero
    # int countValidSelections(int *nums, int numsSize)
    # 对每个 nums[i] == 0 的位置，设左侧和为 L、右侧和为 R。
    # 若 L == R，则左右两个方向都可行（2 种）；若 |L-R| == 1，则恰有一个方向可行。
    # 扫描一遍前缀和即可统计。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .text
    .globl countValidSelections
countValidSelections:
    xorl %eax, %eax  # total
    xorl %ecx, %ecx
.LcountValidSelectionssum:
    cmpl %esi, %ecx
    jge .LcountValidSelectionssum_done
    addl (%rdi,%rcx,4), %eax
    incl %ecx
    jmp .LcountValidSelectionssum
.LcountValidSelectionssum_done:
    xorl %ecx, %ecx  # left
    xorl %r8d, %r8d  # answer
    xorl %edx, %edx  # i
.LcountValidSelectionsloop:
    cmpl %esi, %edx
    jge .LcountValidSelectionsdone
    movl (%rdi,%rdx,4), %r9d
    movl %eax, %r10d
    subl %ecx, %r10d
    subl %r9d, %r10d  # right = total - left - nums[i]
    testl %r9d, %r9d
    jnz .LcountValidSelectionsnext
    cmpl %r10d, %ecx
    jne .LcountValidSelectionsnot_equal
    addl $2, %r8d
    jmp .LcountValidSelectionsnext
.LcountValidSelectionsnot_equal:
    movl %ecx, %r11d
    subl %r10d, %r11d
    jns .LcountValidSelectionsabs_ok
    negl %r11d
.LcountValidSelectionsabs_ok:
    cmpl $1, %r11d
    jne .LcountValidSelectionsnext
    incl %r8d
.LcountValidSelectionsnext:
    addl %r9d, %ecx
    incl %edx
    jmp .LcountValidSelectionsloop
.LcountValidSelectionsdone:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits


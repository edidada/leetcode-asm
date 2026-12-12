# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3452. Sum of Good Numbers
    # int sumOfGoodNumbers(int *nums, int numsSize, int k)
    # nums[i] 若大于所有存在的 nums[i-k] 与 nums[i+k]，则为好数字，累加。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .text
    .globl sumOfGoodNumbers
sumOfGoodNumbers:
    movl %edx, %r11d  # 保存 k
    xorl %eax, %eax  # sum
    xorl %ecx, %ecx  # i
.LsumOfGoodNumbersloop:
    cmpl %esi, %ecx
    jge .LsumOfGoodNumbersdone
    movl (%rdi,%rcx,4), %r8d  # v = nums[i]
    movl %ecx, %r9d
    subl %r11d, %r9d  # 左邻居下标
    js .LsumOfGoodNumbersno_left
    cmpl (%rdi,%r9,4), %r8d
    jle .LsumOfGoodNumbersnext  # 不大于左邻居
.LsumOfGoodNumbersno_left:
    movl %ecx, %r9d
    addl %r11d, %r9d  # 右邻居下标
    cmpl %esi, %r9d
    jge .LsumOfGoodNumbersgood  # 没有右邻居
    cmpl (%rdi,%r9,4), %r8d
    jle .LsumOfGoodNumbersnext  # 不大于右邻居
.LsumOfGoodNumbersgood:
    addl %r8d, %eax
.LsumOfGoodNumbersnext:
    incl %ecx
    jmp .LsumOfGoodNumbersloop
.LsumOfGoodNumbersdone:
    ret
    .section .note.GNU-stack,"",@progbits


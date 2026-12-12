# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3264. Final Array State After K Multiplication Operations I
    # int *getFinalState(int *nums, int numsSize, int k, int multiplier, int *returnSize)
    # 重复 k 次：找到最小值（相同取最靠前的下标），将其乘以 multiplier。
    # 先复制到静态数组，返回该数组。
    #
    # System V AMD64 ABI:
    #   rdi = nums, esi = numsSize, edx = k, ecx = multiplier, r8 = returnSize
    .bss
final_state_buf:
    .zero 100 * 4
    .text
    .globl getFinalState
getFinalState:
    leaq final_state_buf(%rip), %r9
    movl %esi, (%r8)  # *returnSize = numsSize
    xorl %r11d, %r11d
.LgetFinalStatecopy:
    cmpl %esi, %r11d
    jge .LgetFinalStateops_init
    movl (%rdi,%r11,4), %eax
    movl %eax, (%r9,%r11,4)
    incl %r11d
    jmp .LgetFinalStatecopy
.LgetFinalStateops_init:
    xorl %r11d, %r11d  # operation counter
.LgetFinalStateop_loop:
    cmpl %edx, %r11d
    jge .LgetFinalStatedone
    xorl %edi, %edi  # best index = 0
    movl (%r9), %eax  # best value
    movl $1, %r8d  # j = 1
.LgetFinalStatefind:
    cmpl %esi, %r8d
    jge .LgetFinalStatefound
    cmpl %eax, (%r9,%r8,4)
    jge .LgetFinalStatenot_better
    movl (%r9,%r8,4), %eax
    movl %r8d, %edi
.LgetFinalStatenot_better:
    incl %r8d
    jmp .LgetFinalStatefind
.LgetFinalStatefound:
    imull %ecx, %eax  # min * multiplier
    movl %eax, (%r9,%rdi,4)
    incl %r11d
    jmp .LgetFinalStateop_loop
.LgetFinalStatedone:
    movq %r9, %rax
    ret
    .section .note.GNU-stack,"",@progbits


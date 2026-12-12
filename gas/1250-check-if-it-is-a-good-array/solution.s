# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1250. Check If It Is a Good Array
    # bool isGoodArray(int* nums, int numsSize)
    #
    # 裴蜀定理：存在整数系数 x_i 使 sum(a_i * x_i) = 1，当且仅当所有数的 gcd 为 1。
    .text
    .globl isGoodArray
isGoodArray:
    movslq (%rdi), %rax  # 当前 gcd
    movl %esi, %r11d
    decl %r11d  # 剩余元素个数
    movq %rdi, %r8
.LisGoodArrayl:
    testl %r11d, %r11d
    jz .LisGoodArraydone
    addq $4, %r8
    movslq (%r8), %rsi  # 下一个数
.LisGoodArrayg:
    testq %rsi, %rsi
    jz .LisGoodArrayg2
    xorl %edx, %edx
    divq %rsi  # rdx = rax % rsi
    movq %rsi, %rax
    movq %rdx, %rsi
    jmp .LisGoodArrayg
.LisGoodArrayg2:
    decl %r11d
    jmp .LisGoodArrayl
.LisGoodArraydone:
    cmpq $1, %rax
    sete %al
    movzbl %al, %eax
    ret
    .section .note.GNU-stack,"",@progbits


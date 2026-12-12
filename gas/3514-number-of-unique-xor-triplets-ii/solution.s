# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3514. Number of Unique XOR Triplets II
    # int uniqueXorTriplets(int *nums, int numsSize)
    # nums[i] <= 1500，异或结果 < 2048。
    # 先求所有二元组 (i <= j) 的异或集合，再与每个 nums[k] 异或得到三元组集合。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 1
ux_pairs:
    .zero 2048 * 1
ux_trips:
    .zero 2048 * 1
    .text
    .globl uniqueXorTriplets
uniqueXorTriplets:
    leaq ux_pairs(%rip), %r8
    leaq ux_trips(%rip), %r9
    # 清空静态标记数组
    xorl %ecx, %ecx
.LuniqueXorTripletsclear:
    movb $0, (%r8,%rcx,1)
    movb $0, (%r9,%rcx,1)
    incl %ecx
    cmpl $2048, %ecx
    jl .LuniqueXorTripletsclear
    # 二元组异或
    xorl %ecx, %ecx  # i
.LuniqueXorTripletspi:
    cmpl %esi, %ecx
    jge .LuniqueXorTripletspd
    movl %ecx, %edx  # j
.LuniqueXorTripletspj:
    cmpl %esi, %edx
    jge .LuniqueXorTripletspnext
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %eax
    movslq %edx, %r10
    movl (%rdi,%r10,4), %r11d
    xorl %r11d, %eax
    movb $1, (%r8,%rax,1)
    incl %edx
    jmp .LuniqueXorTripletspj
.LuniqueXorTripletspnext:
    incl %ecx
    jmp .LuniqueXorTripletspi
.LuniqueXorTripletspd:
    # 二元组异或 ^ 单个元素
    xorl %ecx, %ecx  # p
.LuniqueXorTripletsti:
    cmpl $2048, %ecx
    jge .LuniqueXorTripletstd
    cmpb $0, (%r8,%rcx,1)
    je .LuniqueXorTripletstnext
    xorl %edx, %edx  # k
.LuniqueXorTripletstj:
    cmpl %esi, %edx
    jge .LuniqueXorTripletstnext
    movl %ecx, %eax
    movslq %edx, %r10
    movl (%rdi,%r10,4), %r11d
    xorl %r11d, %eax
    movb $1, (%r9,%rax,1)
    incl %edx
    jmp .LuniqueXorTripletstj
.LuniqueXorTripletstnext:
    incl %ecx
    jmp .LuniqueXorTripletsti
.LuniqueXorTripletstd:
    # 统计
    xorl %eax, %eax
    xorl %ecx, %ecx
.LuniqueXorTripletscnt:
    cmpl $2048, %ecx
    jge .LuniqueXorTripletsdone
    movzbl (%r9,%rcx,1), %edx
    addl %edx, %eax
    incl %ecx
    jmp .LuniqueXorTripletscnt
.LuniqueXorTripletsdone:
    ret
    .section .note.GNU-stack,"",@progbits


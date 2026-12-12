# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3477. Fruits Into Baskets II
    # int numOfUnplacedFruits(int *fruits, int fruitsSize,
    #                         int *baskets, int basketsSize)
    # 每个水果依次放入第一个容量足够且尚未使用的篮子，统计放不下的数量。
    #
    # System V AMD64 ABI: rdi = fruits, esi = fruitsSize,
    #                      rdx = baskets, ecx = basketsSize
    .bss
    .balign 1
baskets_used:
    .zero 256 * 1
    .text
    .globl numOfUnplacedFruits
numOfUnplacedFruits:
    leaq baskets_used(%rip), %r11
    xorl %eax, %eax
.LnumOfUnplacedFruitszero_used:
    cmpl %ecx, %eax
    jge .LnumOfUnplacedFruitszero_done
    movb $0, (%r11,%rax,1)
    incl %eax
    jmp .LnumOfUnplacedFruitszero_used
.LnumOfUnplacedFruitszero_done:
    xorl %r8d, %r8d  # i = 0
    xorl %r10d, %r10d  # unplaced = 0
.LnumOfUnplacedFruitsouter:
    cmpl %esi, %r8d
    jge .LnumOfUnplacedFruitsdone
    movl (%rdi,%r8,4), %eax  # current fruit
    xorl %r9d, %r9d  # j = 0
.LnumOfUnplacedFruitsinner:
    cmpl %ecx, %r9d
    jge .LnumOfUnplacedFruitsunplaced
    cmpb $0, (%r11,%r9,1)
    jne .LnumOfUnplacedFruitsnext_j
    cmpl %eax, (%rdx,%r9,4)
    jl .LnumOfUnplacedFruitsnext_j
    movb $1, (%r11,%r9,1)  # basket j used
    jmp .LnumOfUnplacedFruitsnext_fruit
.LnumOfUnplacedFruitsnext_j:
    incl %r9d
    jmp .LnumOfUnplacedFruitsinner
.LnumOfUnplacedFruitsunplaced:
    incl %r10d
.LnumOfUnplacedFruitsnext_fruit:
    incl %r8d
    jmp .LnumOfUnplacedFruitsouter
.LnumOfUnplacedFruitsdone:
    movl %r10d, %eax
    ret
    .section .note.GNU-stack,"",@progbits


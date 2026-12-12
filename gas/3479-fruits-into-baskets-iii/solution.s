# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3479. Fruits Into Baskets III
    # int numOfUnplacedFruits(int *fruits, int fruitsSize, int *baskets,
    #                         int basketsSize)
    # Segment tree of maximum capacities.  For each fruit, descend left-first to
    # the leftmost basket whose capacity is at least the fruit, then set it to 0.
    #
    # System V AMD64 ABI: rdi = fruits, esi = fruitsSize, rdx = baskets,
    #                      ecx = basketsSize
    .bss
    .balign 4
fb_tree:
    .zero 300000 * 4
    .text
    .globl numOfUnplacedFruits
numOfUnplacedFruits:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # fruits
    movl %esi, %r13d  # fruitsSize
    movq %rdx, %r14  # baskets
    movl %ecx, %r15d  # basketsSize
    movl $1, %ebx
.LnumOfUnplacedFruitssize_loop:
    cmpl %r15d, %ebx
    jge .LnumOfUnplacedFruitssize_done
    shll $1, %ebx
    jmp .LnumOfUnplacedFruitssize_loop
.LnumOfUnplacedFruitssize_done:
    leaq fb_tree(%rip), %rdi
    movl %ebx, %edx
    addl %edx, %edx
    xorl %ecx, %ecx
.LnumOfUnplacedFruitsclear:
    cmpl %edx, %ecx
    jge .LnumOfUnplacedFruitscleared
    movl $0, (%rdi,%rcx,4)
    incl %ecx
    jmp .LnumOfUnplacedFruitsclear
.LnumOfUnplacedFruitscleared:
    # leaves
    xorl %ecx, %ecx
.LnumOfUnplacedFruitsleaves:
    cmpl %r15d, %ecx
    jge .LnumOfUnplacedFruitsleaves_done
    movl (%r14,%rcx,4), %eax
    leal (%rbx,%rcx,1), %edx
    movl %eax, (%rdi,%rdx,4)
    incl %ecx
    jmp .LnumOfUnplacedFruitsleaves
.LnumOfUnplacedFruitsleaves_done:
    # build internal nodes
    leal -1(%rbx), %ecx
.LnumOfUnplacedFruitsbuild:
    cmpl $0, %ecx
    jle .LnumOfUnplacedFruitsbuilt
    leal (,%rcx,2), %edx
    movl (%rdi,%rdx,4), %eax
    leal 1(%rdx), %esi
    cmpl %eax, (%rdi,%rsi,4)
    jle .LnumOfUnplacedFruitsstore
    movl (%rdi,%rsi,4), %eax
.LnumOfUnplacedFruitsstore:
    movl %eax, (%rdi,%rcx,4)
    decl %ecx
    jmp .LnumOfUnplacedFruitsbuild
.LnumOfUnplacedFruitsbuilt:
    xorl %ebp, %ebp  # unplaced
    xorl %r10d, %r10d  # fruit index
.LnumOfUnplacedFruitsfruit_loop:
    cmpl %r13d, %r10d
    jge .LnumOfUnplacedFruitsdone
    movslq %r10d, %rax
    movl (%r12,%rax,4), %edx  # fruit weight
    cmpl %edx, 4(%rdi)
    jl .LnumOfUnplacedFruitsunplaced
    movl $1, %ecx
.LnumOfUnplacedFruitsdescend:
    cmpl %ebx, %ecx
    jge .LnumOfUnplacedFruitsleaf
    leal (,%rcx,2), %eax
    cmpl %edx, (%rdi,%rax,4)
    jl .LnumOfUnplacedFruitsgo_right
    movl %eax, %ecx
    jmp .LnumOfUnplacedFruitsdescend
.LnumOfUnplacedFruitsgo_right:
    incl %eax
    movl %eax, %ecx
    jmp .LnumOfUnplacedFruitsdescend
.LnumOfUnplacedFruitsleaf:
    movl $0, (%rdi,%rcx,4)
    shrl $1, %ecx
.LnumOfUnplacedFruitsupdate:
    cmpl $0, %ecx
    jle .LnumOfUnplacedFruitsupdated
    leal (,%rcx,2), %eax
    movl (%rdi,%rax,4), %esi
    leal 1(%rax), %r11d
    cmpl %esi, (%rdi,%r11,4)
    jle .LnumOfUnplacedFruitsupdate_store
    movl (%rdi,%r11,4), %esi
.LnumOfUnplacedFruitsupdate_store:
    movl %esi, (%rdi,%rcx,4)
    shrl $1, %ecx
    jmp .LnumOfUnplacedFruitsupdate
.LnumOfUnplacedFruitsupdated:
    incl %r10d
    jmp .LnumOfUnplacedFruitsfruit_loop
.LnumOfUnplacedFruitsunplaced:
    incl %ebp
    incl %r10d
    jmp .LnumOfUnplacedFruitsfruit_loop
.LnumOfUnplacedFruitsdone:
    movl %ebp, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


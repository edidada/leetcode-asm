# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3629. Minimum Jumps to Reach End via Prime Teleportation
    # int minJumps(int *nums, int numsSize)
    # 可以走相邻下标，或在 nums[i] 为素数 p 时传送到任意 nums[j] % p == 0 的下标 j。
    #
    # 先对每个 nums[j] 做质因数分解，把 j 挂到对应素因子的桶里。
    # BFS 时，若当前值 nums[i] 是素数 p，就遍历桶 p（之后清空该桶，避免重复扫描）。
    # 每个桶只会被展开一次，总复杂度接近线性。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 8
head:
    .zero 1000001 * 4
bnext:
    .zero 1000005 * 4
bidx:
    .zero 1000005 * 4
dist:
    .zero 100005 * 4
queue:
    .zero 100005 * 4
    .text
    # edi = v，返回 eax = 1 表示素数
is_prime:
    movl %edi, %r8d
    cmpl $2, %r8d
    jl .Lis_primeno
    je .Lis_primeyes
    testl $1, %r8d
    jz .Lis_primeno
    movl $3, %ecx
.Lis_primeloop:
    movl %ecx, %eax
    imull %ecx, %eax
    cmpl %r8d, %eax
    jg .Lis_primeyes
    movl %r8d, %eax
    xorl %edx, %edx
    divl %ecx
    testl %edx, %edx
    jz .Lis_primeno
    addl $2, %ecx
    jmp .Lis_primeloop
.Lis_primeyes:
    movl $1, %eax
    ret
.Lis_primeno:
    xorl %eax, %eax
    ret
    .globl minJumps
minJumps:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d  # n
    movq %rdi, %r13  # nums
    leaq head(%rip), %r14
    leaq bnext(%rip), %r15
    leaq bidx(%rip), %rbp
    # head[] = -1
    movq %r14, %rdi
    movl $-1, %eax
    movl $1000001, %ecx
    rep stosl
    # 质因数分解建桶
    xorl %r8d, %r8d  # 桶条目计数
    xorl %r9d, %r9d  # j
.LminJumpsfactor_j:
    cmpl %r12d, %r9d
    jge .LminJumpsbuilt
    movl (%r13,%r9,4), %r10d  # v
    movl $2, %r11d
.LminJumpsfactor:
    movl %r11d, %eax
    imull %r11d, %eax
    cmpl %r10d, %eax
    jg .LminJumpsresidual
    movl %r10d, %eax
    xorl %edx, %edx
    divl %r11d
    testl %edx, %edx
    jnz .LminJumpsnext_div
    # 把 j 加入素因子 r11 的桶
    movl %r11d, %ecx
    movl (%r14,%rcx,4), %eax
    movl %eax, (%r15,%r8,4)
    movl %r9d, (%rbp,%r8,4)
    movl %r8d, (%r14,%rcx,4)
    incl %r8d
.LminJumpsdiv_power:
    movl %r10d, %eax
    xorl %edx, %edx
    divl %r11d
    testl %edx, %edx
    jnz .LminJumpsnext_div
    movl %eax, %r10d
    jmp .LminJumpsdiv_power
.LminJumpsnext_div:
    incl %r11d
    jmp .LminJumpsfactor
.LminJumpsresidual:
    cmpl $1, %r10d
    jle .LminJumpsnext_j
    movl %r10d, %ecx
    movl (%r14,%rcx,4), %eax
    movl %eax, (%r15,%r8,4)
    movl %r9d, (%rbp,%r8,4)
    movl %r8d, (%r14,%rcx,4)
    incl %r8d
.LminJumpsnext_j:
    incl %r9d
    jmp .LminJumpsfactor_j
.LminJumpsbuilt:
    # dist[] = -1
    leaq dist(%rip), %rdi
    movl $-1, %eax
    movl %r12d, %ecx
    rep stosl
    leaq dist(%rip), %rdx
    movl $0, (%rdx)
    leaq queue(%rip), %rdx
    movl $0, (%rdx)
    xorl %ebx, %ebx  # 队头
    movl $1, %r11d  # 队尾
.LminJumpsbfs:
    cmpl %r11d, %ebx
    jge .LminJumpsunreach
    leaq queue(%rip), %rdx
    movl (%rdx,%rbx,4), %eax
    incl %ebx
    leal -1(%r12), %edx
    cmpl %edx, %eax
    je .LminJumpsfound
    movl %eax, %r9d  # i
    # 左邻
    movl %eax, %ecx
    decl %ecx
    js .LminJumpsno_left
    leaq dist(%rip), %rdx
    cmpl $-1, (%rdx,%rcx,4)
    jne .LminJumpsno_left
    movl (%rdx,%r9,4), %esi
    incl %esi
    movl %esi, (%rdx,%rcx,4)
    leaq queue(%rip), %rdx
    movl %ecx, (%rdx,%r11,4)
    incl %r11d
.LminJumpsno_left:
    # 右邻
    movl %r9d, %ecx
    incl %ecx
    cmpl %r12d, %ecx
    jge .LminJumpsno_right
    leaq dist(%rip), %rdx
    cmpl $-1, (%rdx,%rcx,4)
    jne .LminJumpsno_right
    movl (%rdx,%r9,4), %esi
    incl %esi
    movl %esi, (%rdx,%rcx,4)
    leaq queue(%rip), %rdx
    movl %ecx, (%rdx,%r11,4)
    incl %r11d
.LminJumpsno_right:
    # 素数传送
    movl (%r13,%r9,4), %edi
    call is_prime
    testl %eax, %eax
    jz .LminJumpsbfs
    movl (%r13,%r9,4), %ecx  # p
    movl (%r14,%rcx,4), %r8d  # 链表头
    movl $-1, (%r14,%rcx,4)
.LminJumpslist:
    cmpl $-1, %r8d
    je .LminJumpsbfs
    movl (%rbp,%r8,4), %esi  # j
    leaq dist(%rip), %rdx
    cmpl $-1, (%rdx,%rsi,4)
    jne .LminJumpslist_next
    movl (%rdx,%r9,4), %r10d
    incl %r10d
    movl %r10d, (%rdx,%rsi,4)
    leaq queue(%rip), %rdx
    movl %esi, (%rdx,%r11,4)
    incl %r11d
.LminJumpslist_next:
    movl (%r15,%r8,4), %r8d
    jmp .LminJumpslist
.LminJumpsfound:
    leaq dist(%rip), %rdx
    movl (%rdx,%rax,4), %eax
    jmp .LminJumpsret
.LminJumpsunreach:
    movl $-1, %eax
.LminJumpsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits


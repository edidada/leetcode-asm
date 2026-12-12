# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1583. Count Unhappy Friends
    # int unhappyFriends(int n, int** preferences, int preferencesSize, int* preferencesColSize,
    #                    int** pairs, int pairsSize, int* pairsColSize)
    .bss
rk83:
    .zero 260100 * 4
pt83:
    .zero 510 * 4
    .text
    .globl unhappyFriends
unhappyFriends:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movq %rsp, %rbp
    movl %edi, %r12d  # n
    movq %rsi, %r13  # preferences
    movq %r8, %r14  # pairs
    movl %r9d, %r15d  # pairsSize
    # rank[x*n+u] = 位置
    xorl %ecx, %ecx
.LunhappyFriendsrx:
    cmpl %r12d, %ecx
    jge .LunhappyFriendsrxd
    movslq %ecx, %rax
    movq (%r13,%rax,8), %rdx
    movl %ecx, %eax
    imull %r12d, %eax
    movl %eax, (%rbp)  # base = x*n
    xorl %r8d, %r8d
.LunhappyFriendsry:
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %r8d
    jge .LunhappyFriendsryd
    movslq %r8d, %rax
    movl (%rdx,%rax,4), %edx  # u
    # 写 rk[base + u]
    movl (%rbp), %eax
    addl %edx, %eax
    cdqe 
    leaq rk83(%rip), %r9
    movl %r8d, (%r9,%rax,4)
    movslq %ecx, %rax
    movq (%r13,%rax,8), %rdx
    incl %r8d
    jmp .LunhappyFriendsry
.LunhappyFriendsryd:
    incl %ecx
    jmp .LunhappyFriendsrx
.LunhappyFriendsrxd:
    # partner
    leaq pt83(%rip), %r9
    xorl %ecx, %ecx
.LunhappyFriendsp:
    cmpl %r15d, %ecx
    jge .LunhappyFriendspd
    movslq %ecx, %rax
    movq (%r14,%rax,8), %rdx
    movl (%rdx), %r8d
    movl 4(%rdx), %r10d
    movslq %r8d, %r8
    movl %r10d, (%r9,%r8,4)
    movslq %r10d, %r10
    movl %r8d, (%r9,%r10,4)
    incl %ecx
    jmp .LunhappyFriendsp
.LunhappyFriendspd:
    # 统计
    xorl %r11d, %r11d  # 答案
    xorl %ecx, %ecx  # x
.LunhappyFriendscx:
    cmpl %r12d, %ecx
    jge .LunhappyFriendscxd
    leaq pt83(%rip), %r9
    movslq %ecx, %rax
    movl (%r9,%rax,4), %r8d  # y = partner[x]
    movq (%r13,%rax,8), %rdx  # 偏好表
    xorl %r10d, %r10d  # k
.LunhappyFriendsck:
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %r10d
    jge .LunhappyFriendscxn
    movslq %r10d, %rax
    movl (%rdx,%rax,4), %eax  # u
    cmpl %r8d, %eax
    je .LunhappyFriendscxn
    # pu = partner[u]
    movslq %eax, %rdi
    movl (%r9,%rdi,4), %esi
    # 比较 rk[u*n+x] 与 rk[u*n+pu]
    movl %eax, %edi
    imull %r12d, %edi
    movl %edi, %eax
    addl %ecx, %eax
    cdqe 
    leaq rk83(%rip), %rbx
    movl (%rbx,%rax,4), %edi
    movl 8(%rbp), %eax
    movl %edi, %eax
    # 第二项
    movl 8(%rbp), %edi
    movl %r10d, %eax
    movslq %r10d, %rax
    movl (%rdx,%rax,4), %eax
    imull %r12d, %eax
    addl %esi, %eax
    cdqe 
    movl (%rbx,%rax,4), %eax
    # 重新取第一项
    movslq %r10d, %rdi
    movl (%rdx,%rdi,4), %edi
    imull %r12d, %edi
    addl %ecx, %edi
    movslq %edi, %rdi
    movl (%rbx,%rdi,4), %edi
    cmpl %eax, %edi
    jge .LunhappyFriendsckn
    incl %r11d
    jmp .LunhappyFriendscxn
.LunhappyFriendsckn:
    incl %r10d
    jmp .LunhappyFriendsck
.LunhappyFriendscxn:
    incl %ecx
    jmp .LunhappyFriendscx
.LunhappyFriendscxd:
    movl %r11d, %eax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits


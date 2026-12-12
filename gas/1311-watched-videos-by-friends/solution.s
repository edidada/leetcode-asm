# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1311. Get Watched Videos by Your Friends
    # char*** watchedVideosByFriends(char*** watchedVideos, int n, int* watchedVideosColSize,
    #                                int** friends, int friendsSize, int* friendsColSize,
    #                                int id, int level, int* returnSize)
    #
    # BFS 求出每个人到 id 的距离，取距离为 level 的人，汇总他们看过的视频，
    # 按 (观看次数升序, 视频名升序) 排序后输出。
    .bss
    .balign 16
dist11:
    .zero 200 * 4
q11:
    .zero 200 * 4
names11:
    .zero 10000 * 8
cnt11:
    .zero 10000 * 4
    .text
    .globl watchedVideosByFriends
watchedVideosByFriends:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $64, %rsp
    movq %rdi, 24(%rsp)  # watchedVideos
    movl %esi, 40(%rsp)  # n
    movq %rdx, 32(%rsp)  # watchedVideosColSize
    movq %rcx, %r14  # friends
    movq %r9, %r15  # friendsColSize
    movl 16(%rbp), %eax
    movl %eax, 8(%rsp)  # id
    movl 24(%rbp), %eax
    movl %eax, 12(%rsp)  # level
    movq 32(%rbp), %rax
    movq %rax, 16(%rsp)  # returnSize
    leaq dist11(%rip), %rdi
    movl $200, %ecx
    movl $-1, %eax
    rep stosl
    # ---- BFS ----
    leaq dist11(%rip), %r8
    leaq q11(%rip), %r9
    movl 8(%rsp), %eax
    movslq %eax, %rbx
    movl $0, (%r8,%rbx,4)
    movl %eax, (%r9)
    xorl %r10d, %r10d  # head
    movl $1, %r11d  # tail
.LwatchedVideosByFriendsbfs:
    cmpl %r11d, %r10d
    jge .LwatchedVideosByFriendsbfd
    movslq (%r9,%r10,4), %rbx
    incl %r10d
    movl (%r8,%rbx,4), %ecx
    movq (%r14,%rbx,8), %rdx
    movl (%r15,%rbx,4), %esi
    xorl %edi, %edi
.LwatchedVideosByFriendsfn:
    cmpl %esi, %edi
    jge .LwatchedVideosByFriendsbfs
    movl (%rdx,%rdi,4), %eax
    movslq %eax, %rax
    cmpl $-1, (%r8,%rax,4)
    jne .LwatchedVideosByFriendsfnn
    leal 1(%ecx), %ebx
    movl %ebx, (%r8,%rax,4)
    movl %eax, (%r9,%r11,4)
    incl %r11d
.LwatchedVideosByFriendsfnn:
    incl %edi
    jmp .LwatchedVideosByFriendsfn
    # ---- 汇总 level 层好友的视频 ----
.LwatchedVideosByFriendsbfd:
    movl $0, 48(%rsp)  # m = 去重后的视频数
    xorl %ebx, %ebx  # v
.LwatchedVideosByFriendscv:
    cmpl 40(%rsp), %ebx
    jge .LwatchedVideosByFriendscvd
    leaq dist11(%rip), %r8
    movl (%r8,%rbx,4), %eax
    cmpl 12(%rsp), %eax
    jne .LwatchedVideosByFriendscvn
    movq 24(%rsp), %rdx
    movq (%rdx,%rbx,8), %rdx  # 该人的视频数组
    movq 32(%rsp), %rsi
    movl (%rsi,%rbx,4), %esi  # 视频数
    xorl %edi, %edi
.LwatchedVideosByFriendsck:
    cmpl %esi, %edi
    jge .LwatchedVideosByFriendscvn
    movq (%rdx,%rdi,8), %rcx  # 视频名
    xorl %r9d, %r9d
.LwatchedVideosByFriendsse:
    cmpl 48(%rsp), %r9d
    jge .LwatchedVideosByFriendssnew
    leaq names11(%rip), %r10
    movq (%r10,%r9,8), %r10
    xorl %r11d, %r11d
.LwatchedVideosByFriendscmpb:
    movb (%rcx,%r11,1), %al
    cmpb (%r10,%r11,1), %al
    jne .LwatchedVideosByFriendssnext
    testb %al, %al
    jz .LwatchedVideosByFriendsseq
    incq %r11
    jmp .LwatchedVideosByFriendscmpb
.LwatchedVideosByFriendsseq:
    leaq cnt11(%rip), %rax
    incl (%rax,%r9,4)
    jmp .LwatchedVideosByFriendsckn
.LwatchedVideosByFriendssnew:
    movslq 48(%rsp), %rax
    leaq names11(%rip), %r10
    movq %rcx, (%r10,%rax,8)
    leaq cnt11(%rip), %r10
    movl $1, (%r10,%rax,4)
    incl %eax
    movl %eax, 48(%rsp)
    jmp .LwatchedVideosByFriendsckn
.LwatchedVideosByFriendssnext:
    incl %r9d
    jmp .LwatchedVideosByFriendsse
.LwatchedVideosByFriendsckn:
    incl %edi
    jmp .LwatchedVideosByFriendsck
.LwatchedVideosByFriendscvn:
    incl %ebx
    jmp .LwatchedVideosByFriendscv
    # ---- 按 (次数, 名称) 插入排序 ----
.LwatchedVideosByFriendscvd:
    movl $1, %ecx
.LwatchedVideosByFriendss1:
    cmpl 48(%rsp), %ecx
    jge .LwatchedVideosByFriendssdone
    leaq names11(%rip), %rax
    movq (%rax,%rcx,8), %r8
    leaq cnt11(%rip), %rax
    movl (%rax,%rcx,4), %r9d
    movl %ecx, %edx
    decl %edx
.LwatchedVideosByFriendss2:
    testl %edx, %edx
    js .LwatchedVideosByFriendss3
    leaq cnt11(%rip), %rax
    movl (%rax,%rdx,4), %r10d
    cmpl %r9d, %r10d
    jg .LwatchedVideosByFriendsshift
    jl .LwatchedVideosByFriendss3
    leaq names11(%rip), %rax
    movq (%rax,%rdx,8), %r11
    xorl %esi, %esi
.LwatchedVideosByFriendscmps:
    movb (%r11,%rsi,1), %al
    cmpb (%r8,%rsi,1), %al
    ja .LwatchedVideosByFriendsshift
    jb .LwatchedVideosByFriendss3
    testb %al, %al
    jz .LwatchedVideosByFriendss3
    incq %rsi
    jmp .LwatchedVideosByFriendscmps
.LwatchedVideosByFriendsshift:
    leaq names11(%rip), %rax
    movq (%rax,%rdx,8), %r11
    movq %r11, 8(%rax,%rdx,8)
    leaq cnt11(%rip), %rax
    movl (%rax,%rdx,4), %r10d
    movl %r10d, 4(%rax,%rdx,4)
    decl %edx
    jmp .LwatchedVideosByFriendss2
.LwatchedVideosByFriendss3:
    movslq %edx, %rdx
    leaq names11(%rip), %rax
    movq %r8, 8(%rax,%rdx,8)
    leaq cnt11(%rip), %rax
    movl %r9d, 4(%rax,%rdx,4)
    incl %ecx
    jmp .LwatchedVideosByFriendss1
.LwatchedVideosByFriendssdone:
    movq 16(%rsp), %rcx
    movl 48(%rsp), %eax
    movl %eax, (%rcx)
    leaq names11(%rip), %rax
    addq $64, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits


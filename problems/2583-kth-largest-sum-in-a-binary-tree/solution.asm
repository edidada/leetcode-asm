; LeetCode 2583. Kth Largest Sum in a Binary Tree
; long long kthLargestLevelSum(struct TreeNode *root, int k)
; 用静态队列做 BFS，逐层累加节点值得到每层和；把所有层和排序（升序）后，
; 第 k 大的层和即 sums[层数 - k]。层数不足 k 时返回 -1。
;
; struct TreeNode 布局: val 在 0, left 在 8, right 在 16。
; System V AMD64 ABI: rdi = root, esi = k, 返回值 rax

default rel

section .bss
align 8
bt_queue:
    resq 100005
bt_sums:
    resq 100005
bt_head:
    resd 1
bt_tail:
    resd 1
bt_levels:
    resd 1

section .text
global kthLargestLevelSum
kthLargestLevelSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi                ; root
    mov     r13d, esi               ; k
    test    r12, r12
    jz      .no_levels

    lea     rbx, [rel bt_queue]
    lea     r14, [rel bt_sums]
    mov     qword [rbx], r12
    mov     dword [rel bt_head], 0
    mov     dword [rel bt_tail], 1
    mov     dword [rel bt_levels], 0
.bfs:
    mov     eax, dword [rel bt_head]
    mov     ecx, dword [rel bt_tail]
    cmp     eax, ecx
    jge     .bfs_done
    mov     r15d, ecx               ; 本层结束位置
    xor     ebp, ebp                ; 本层和
.level:
    mov     eax, dword [rel bt_head]
    cmp     eax, r15d
    jge     .level_end
    mov     rdx, qword [rbx + rax*8]
    inc     eax
    mov     dword [rel bt_head], eax
    movsxd  rcx, dword [rdx]
    add     rbp, rcx
    mov     rdi, qword [rdx + 8]
    test    rdi, rdi
    jz      .no_left
    mov     eax, dword [rel bt_tail]
    mov     qword [rbx + rax*8], rdi
    inc     eax
    mov     dword [rel bt_tail], eax
.no_left:
    mov     rdi, qword [rdx + 16]
    test    rdi, rdi
    jz      .level
    mov     eax, dword [rel bt_tail]
    mov     qword [rbx + rax*8], rdi
    inc     eax
    mov     dword [rel bt_tail], eax
    jmp     .level
.level_end:
    mov     eax, dword [rel bt_levels]
    mov     qword [r14 + rax*8], rbp
    inc     eax
    mov     dword [rel bt_levels], eax
    jmp     .bfs
.bfs_done:
    mov     eax, dword [rel bt_levels]
    cmp     r13d, eax
    jg      .no_levels
    mov     rdi, r14
    mov     esi, eax
    call    hs64_sort
    mov     eax, dword [rel bt_levels]
    sub     eax, r13d
    mov     rax, qword [r14 + rax*8]
    jmp     .ret
.no_levels:
    mov     rax, -1
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; hs64_sift(long long *a, int n, int i) —— 大顶堆下沉
hs64_sift:
    mov     esi, esi
    mov     edx, edx
.outer:
    mov     eax, edx
    add     eax, eax
    inc     eax
    cmp     eax, esi
    jge     .done
    mov     r8d, eax
    lea     r9d, [rax + 1]
    cmp     r9d, esi
    jge     .cmp
    mov     r10, qword [rdi + r9*8]
    mov     r11, qword [rdi + rax*8]
    cmp     r10, r11
    jle     .cmp
    mov     r8d, r9d
.cmp:
    mov     r10, qword [rdi + rdx*8]
    mov     r11, qword [rdi + r8*8]
    cmp     r11, r10
    jle     .done
    mov     qword [rdi + rdx*8], r11
    mov     qword [rdi + r8*8], r10
    mov     edx, r8d
    jmp     .outer
.done:
    ret

; hs64_sort(long long *a, int n) —— 原地堆排序（升序）
hs64_sort:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    mov     ebx, r13d
    sar     ebx, 1
    dec     ebx
.build:
    cmp     ebx, 0
    jl      .built
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, ebx
    call    hs64_sift
    dec     ebx
    jmp     .build
.built:
    mov     ebp, r13d
    dec     ebp
.extract:
    cmp     ebp, 0
    jle     .done
    mov     rax, qword [r12]
    mov     rcx, qword [r12 + rbp*8]
    mov     qword [r12], rcx
    mov     qword [r12 + rbp*8], rax
    mov     rdi, r12
    mov     esi, ebp
    xor     edx, edx
    call    hs64_sift
    dec     ebp
    jmp     .extract
.done:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 3331. Find Subtree Sizes After Changes
; int *findSubtreeSizes(int *parent, int parentSize, char *s, int *returnSize)
; 1. 对原树做 DFS 先序，维护当前路径上每种字符最近出现的结点，
;    把每个结点改接到最近的同字符祖先（不存在则保持原父亲）。
; 2. 按先序逆序累加子树大小。
;
; System V AMD64 ABI: rdi = parent, esi = parentSize, rdx = s, rcx = returnSize

default rel

section .bss
align 4
t3331_head:
    resd 100005
t3331_next:
    resd 100005
t3331_stack:
    resd 100005
t3331_order:
    resd 100005
t3331_path:
    resd 100005
t3331_cprev:
    resd 100005
t3331_np:
    resd 100005
t3331_size:
    resd 100005
t3331_top:
    resd 26

section .text
global findSubtreeSizes
findSubtreeSizes:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    push    rcx                     ; returnSize
    mov     r12, rdi                ; parent
    mov     r13d, esi               ; n
    mov     r14, rdx                ; s

    ; head[0..n-1] = -1
    lea     r8, [rel t3331_head]
    mov     rdi, r8
    mov     eax, -1
    mov     ecx, r13d
    rep stosd

    ; 建立孩子链表
    lea     r9, [rel t3331_next]
    mov     ecx, 1
.build:
    cmp     ecx, r13d
    jge     .dfs
    movsxd  rax, dword [r12 + rcx*4]
    mov     edx, dword [r8 + rax*4]
    mov     dword [r9 + rcx*4], edx
    mov     dword [r8 + rax*4], ecx
    inc     ecx
    jmp     .build

    ; 先序遍历
.dfs:
    lea     r8, [rel t3331_stack]
    mov     dword [r8], 0
    mov     r9d, 1
    lea     r10, [rel t3331_order]
    xor     r11d, r11d
    lea     rsi, [rel t3331_head]
    lea     rdi, [rel t3331_next]
.dloop:
    test    r9d, r9d
    jz      .path_prep
    dec     r9d
    mov     edx, dword [r8 + r9*4]
    mov     dword [r10 + r11*4], edx
    inc     r11d
    mov     eax, dword [rsi + rdx*4]
.cloop:
    cmp     eax, -1
    je      .dloop
    mov     dword [r8 + r9*4], eax
    inc     r9d
    mov     eax, dword [rdi + rax*4]
    jmp     .cloop

.path_prep:
    lea     r8, [rel t3331_top]
    mov     rdi, r8
    mov     eax, -1
    mov     ecx, 26
    rep stosd
    lea     r9, [rel t3331_path]
    lea     r10, [rel t3331_cprev]
    lea     rbp, [rel t3331_np]
    lea     rdi, [rel t3331_order]
    xor     edx, edx                ; path 深度
    xor     ecx, ecx                ; order 下标
.ploop:
    cmp     ecx, r11d
    jge     .sizes
    mov     eax, dword [rdi + rcx*4]    ; v
    movsxd  rbx, dword [r12 + rax*4]    ; 原父亲
.pop:
    test    edx, edx
    jz      .pop_done
    lea     esi, [rdx - 1]
    cmp     dword [r9 + rsi*4], ebx
    je      .pop_done
    mov     esi, dword [r9 + rsi*4]     ; u
    dec     edx
    movzx   eax, byte [r14 + rsi]
    sub     eax, 'a'
    mov     esi, dword [r10 + rsi*4]
    mov     dword [r8 + rax*4], esi
    jmp     .pop
.pop_done:
    mov     eax, dword [rdi + rcx*4]    ; 重新取 v
    movzx   esi, byte [r14 + rax]
    sub     esi, 'a'
    mov     ebx, dword [r8 + rsi*4]     ; 最近同字符祖先
    test    ebx, ebx
    jns     .has_anc
    movsxd  rbx, dword [r12 + rax*4]    ; 没有则保持原父亲
.has_anc:
    mov     dword [rbp + rax*4], ebx
    mov     ebx, dword [r8 + rsi*4]
    mov     dword [r10 + rax*4], ebx    ; cprev[v] = 旧栈顶
    mov     dword [r8 + rsi*4], eax     ; top[ch] = v
    mov     dword [r9 + rdx*4], eax     ; path[depth] = v
    inc     edx
    inc     ecx
    jmp     .ploop

.sizes:
    lea     rdi, [rel t3331_size]
    mov     eax, 1
    mov     ecx, r13d
    rep stosd
    lea     rsi, [rel t3331_order]
    lea     rdi, [rel t3331_size]
    lea     rbp, [rel t3331_np]
    mov     ecx, r11d
    dec     ecx
.rev:
    test    ecx, ecx
    js      .out
    mov     eax, dword [rsi + rcx*4]
    mov     edx, dword [rbp + rax*4]
    test    edx, edx
    js      .rev_next
    mov     r8d, dword [rdi + rax*4]
    add     dword [rdi + rdx*4], r8d
.rev_next:
    dec     ecx
    jmp     .rev
.out:
    pop     rcx
    mov     dword [rcx], r13d
    lea     rax, [rel t3331_size]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

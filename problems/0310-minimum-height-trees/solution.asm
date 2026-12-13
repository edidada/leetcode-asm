; LeetCode 310. Minimum Height Trees
; int *findMinHeightTrees(int n, int **edges, int edgesSize, int *edgesColSize, int *returnSize)
;
; 反复剥离叶子：用 rm 标记已删除节点，剩余节点数降到 1 或 2 时，未删除的节点就是答案。

default rel

%define MAXN 2005
%define MAXE 4005

section .bss
align 4
head310: resd MAXN
deg310:  resd MAXN
rm310:   resd MAXN
to310:   resd MAXE
nxt310:  resd MAXE
c310:    resd MAXN
nx310:   resd MAXN
res310:  resd MAXN

section .text

global findMinHeightTrees
findMinHeightTrees:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    mov     rbp, rsi
    mov     r11d, edx
    mov     r15, rcx

    lea     r13, [rel head310]
    lea     r14, [rel deg310]
    lea     rbx, [rel to310]
    lea     r10, [rel nxt310]
    lea     rdi, [rel rm310]

    xor     ecx, ecx
.init:
    cmp     ecx, r12d
    jge     .init_done
    mov     dword [r13 + rcx*4], -1
    mov     dword [r14 + rcx*4], 0
    mov     dword [rdi + rcx*4], 0
    inc     ecx
    jmp     .init
.init_done:
    xor     r8d, r8d
.edges:
    cmp     r8d, r11d
    jge     .edges_done
    mov     rax, [rbp + r8*8]
    mov     ecx, [rax]
    mov     edx, [rax + 4]
    lea     eax, [r8 + r8]
    mov     [rbx + rax*4], edx
    mov     esi, [r13 + rcx*4]
    mov     [r10 + rax*4], esi
    mov     [r13 + rcx*4], eax
    inc     dword [r14 + rcx*4]
    inc     eax
    mov     [rbx + rax*4], ecx
    mov     esi, [r13 + rdx*4]
    mov     [r10 + rax*4], esi
    mov     [r13 + rdx*4], eax
    inc     dword [r14 + rdx*4]
    inc     r8d
    jmp     .edges
.edges_done:
    mov     dword [r15], 0
    cmp     r12d, 1
    jg      .peel_init
    lea     rax, [rel res310]
    mov     dword [rax], 0
    mov     dword [r15], 1
    jmp     .ret
.peel_init:
    lea     rsi, [rel c310]
    lea     r9, [rel nx310]
    xor     ecx, ecx
    xor     ebp, ebp
.leaves:
    cmp     ecx, r12d
    jge     .leaves_done
    cmp     dword [r14 + rcx*4], 1
    jg      .l_next
    mov     [rsi + rbp*4], ecx
    inc     ebp
.l_next:
    inc     ecx
    jmp     .leaves
.leaves_done:
    mov     r8d, r12d
.round:
    cmp     r8d, 2
    jle     .collect
    xor     r11d, r11d
    xor     ecx, ecx
.mark:
    cmp     ecx, ebp
    jge     .mark_done
    mov     eax, [rsi + rcx*4]
    mov     dword [rdi + rax*4], 1
    inc     ecx
    jmp     .mark
.mark_done:
    xor     ecx, ecx
.expand:
    cmp     ecx, ebp
    jge     .expand_done
    mov     eax, [rsi + rcx*4]
    mov     edx, [r13 + rax*4]
.nb:
    cmp     edx, -1
    je      .nb_done
    mov     eax, [rbx + rdx*4]
    cmp     dword [rdi + rax*4], 0
    jne     .nb_next
    dec     dword [r14 + rax*4]
    cmp     dword [r14 + rax*4], 1
    jne     .nb_next
    mov     [r9 + r11*4], eax
    inc     r11d
.nb_next:
    mov     edx, [r10 + rdx*4]
    jmp     .nb
.nb_done:
    inc     ecx
    jmp     .expand
.expand_done:
    sub     r8d, ebp
    xor     ecx, ecx
.cp:
    cmp     ecx, r11d
    jge     .cp_done
    mov     eax, [r9 + rcx*4]
    mov     [rsi + rcx*4], eax
    inc     ecx
    jmp     .cp
.cp_done:
    mov     ebp, r11d
    jmp     .round
.collect:
    lea     r9, [rel res310]
    xor     ecx, ecx
    xor     edx, edx
.coll:
    cmp     ecx, r12d
    jge     .coll_done
    cmp     dword [rdi + rcx*4], 0
    jne     .coll_next
    mov     [r9 + rdx*4], ecx
    inc     edx
.coll_next:
    inc     ecx
    jmp     .coll
.coll_done:
    mov     [r15], edx
    mov     rax, r9
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
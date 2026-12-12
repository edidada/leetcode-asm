; LeetCode 2246. Longest Path With Different Adjacent Characters
; int longestPath(int* parent, int parentSize, char* s)
;
; parent[i] < i，因此按下标从大到小把子树高度并到父节点：
; 只有 s[i] != s[parent] 才能接上，每个节点保留最大的两条子链。

section .bss
d1_46: resd 100005
d2_46: resd 100005
h46:   resd 100005

section .text
global longestPath
longestPath:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi                 ; parent
    mov     r12d, esi                ; n
    mov     r13, rdx                 ; s
    mov     r14d, 1                  ; ans 至少为 1
    ; 清 d1/d2
    xor     ecx, ecx
.z:
    cmp     ecx, r12d
    jge     .zd
    movsxd  rax, ecx
    lea     r8, [rel d1_46]
    mov     dword [r8 + rax*4], 0
    lea     r8, [rel d2_46]
    mov     dword [r8 + rax*4], 0
    inc     ecx
    jmp     .z
.zd:
    mov     r15d, r12d
    dec     r15d                     ; i = n-1 .. 1
.loop:
    cmp     r15d, 1
    jl      .done
    ; h[i] = 1 + d1[i]
    lea     r8, [rel d1_46]
    movsxd  rax, r15d
    mov     ecx, [r8 + rax*4]
    mov     edx, ecx
    inc     edx                      ; h
    lea     r8, [rel h46]
    mov     [r8 + rax*4], edx
    ; 经过 i 的最长路径 = 1 + d1 + d2
    lea     r8, [rel d2_46]
    mov     r9d, [r8 + rax*4]
    mov     r10d, ecx
    add     r10d, r9d
    inc     r10d
    cmp     r10d, r14d
    jle     .nobest
    mov     r14d, r10d
.nobest:
    cmp     edx, r14d
    jle     .nobest2
    mov     r14d, edx
.nobest2:
    ; 向父节点传递
    movsxd  rax, r15d
    mov     r8d, [rbx + rax*4]       ; p
    movsxd  r9, r15d
    movzx   r10d, byte [r13 + r9]
    movsxd  r9, r8d
    movzx   r11d, byte [r13 + r9]
    cmp     r10d, r11d
    je      .nx
    ; cand = h[i]
    lea     r10, [rel h46]
    movsxd  rax, r15d
    mov     edx, [r10 + rax*4]       ; cand
    lea     r10, [rel d1_46]
    mov     ecx, [r10 + r9*4]
    cmp     edx, ecx
    jle     .tryd2
    ; d2[p] = d1[p]; d1[p] = cand
    lea     r11, [rel d2_46]
    mov     [r11 + r9*4], ecx
    mov     [r10 + r9*4], edx
    jmp     .nx
.tryd2:
    lea     r11, [rel d2_46]
    mov     ecx, [r11 + r9*4]
    cmp     edx, ecx
    jle     .nx
    mov     [r11 + r9*4], edx
.nx:
    dec     r15d
    jmp     .loop
.done:
    ; 根节点的组合
    lea     r8, [rel d1_46]
    mov     ecx, [r8]
    lea     r8, [rel d2_46]
    mov     edx, [r8]
    mov     eax, ecx
    add     eax, edx
    inc     eax
    cmp     eax, r14d
    jle     .d2
    mov     r14d, eax
.d2:
    mov     eax, ecx
    inc     eax
    cmp     eax, r14d
    jle     .ret
    mov     r14d, eax
.ret:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

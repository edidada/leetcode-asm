; LeetCode 433. Minimum Genetic Mutation
; int minMutation(char *startGene, char *endGene, char **bank, int bankSize)
; 图 = 起点 + bank，边为 8 位基因串汉明距离 1，BFS 求最短路。
default rel

section .bss
genes:  resq 32
dist:   resd 32
queue:  resd 32

section .text
global minMutation

; rdi/rsi 两个 8 字节串，eax = 1 表示完全相同
streq8:
    xor     ecx, ecx
.seq:
    cmp     ecx, 8
    jge     .eq
    mov     al, [rdi + rcx]
    cmp     al, [rsi + rcx]
    jne     .ne
    inc     ecx
    jmp     .seq
.eq:
    mov     eax, 1
    ret
.ne:
    xor     eax, eax
    ret

; rdi/rsi 两个 8 字节串，eax = 1 表示汉明距离恰为 1
hamming1:
    xor     eax, eax
    xor     ecx, ecx
.hl:
    cmp     ecx, 8
    jge     .hd
    mov     dl, [rdi + rcx]
    cmp     dl, [rsi + rcx]
    je      .hs
    inc     eax
.hs:
    inc     ecx
    jmp     .hl
.hd:
    cmp     eax, 1
    sete    al
    movzx   eax, al
    ret

minMutation:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16                 ; [rsp] = 队列尾指针
    mov     r12, rsi                ; endGene
    mov     r15d, ecx               ; bankSize
    mov     r10, rdx                ; bank
    lea     rbx, [genes]
    mov     [rbx], rdi              ; genes[0] = startGene
    xor     eax, eax
.build:
    cmp     eax, r15d
    jge     .built
    mov     rdx, [r10 + rax*8]
    mov     [rbx + rax*8 + 8], rdx
    inc     eax
    jmp     .build
.built:
    inc     r15d                    ; N = bankSize + 1
    lea     r13, [dist]
    lea     r14, [queue]
    xor     eax, eax
.init:
    cmp     eax, r15d
    jge     .initdone
    mov     dword [r13 + rax*4], -1
    inc     eax
    jmp     .init
.initdone:
    mov     dword [r13], 0
    mov     dword [r14], 0
    mov     rdi, [rbx]
    mov     rsi, r12
    call    streq8
    test    eax, eax
    jz      .bfs
    xor     eax, eax
    jmp     .done
.bfs:
    xor     ebp, ebp                ; head
    mov     dword [rsp], 1          ; tail
.loop:
    mov     eax, [rsp]
    cmp     ebp, eax
    jge     .fail
    mov     eax, [r14 + rbp*4]
    inc     ebp
    mov     r11d, eax               ; v
    mov     r8d, [r13 + r11*4]      ; dist[v]
    test    r11d, r11d
    jz      .scan
    mov     rdi, [rbx + r11*8]
    mov     rsi, r12
    call    streq8
    test    eax, eax
    jnz     .found
.scan:
    xor     r9d, r9d                ; u
.u:
    cmp     r9d, r15d
    jge     .loop
    cmp     dword [r13 + r9*4], -1
    jne     .nextu
    mov     rdi, [rbx + r11*8]
    mov     rsi, [rbx + r9*8]
    call    hamming1
    test    eax, eax
    jz      .nextu
    lea     eax, [r8 + 1]
    mov     [r13 + r9*4], eax
    mov     ecx, [rsp]
    mov     [r14 + rcx*4], r9d
    inc     ecx
    mov     [rsp], ecx
.nextu:
    inc     r9d
    jmp     .u
.found:
    mov     eax, r8d
    jmp     .done
.fail:
    mov     eax, -1
.done:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
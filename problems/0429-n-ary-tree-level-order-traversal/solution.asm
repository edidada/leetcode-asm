; LeetCode 429. N-ary Tree Level Order Traversal
; int **levelOrderNary(struct NaryNode *root, int *returnSize, int **returnColumnSizes)
; 两遍 DFS：先统计每层结点数与前缀偏移，再按层填入连续缓冲区。
;
; NaryNode: val 0, numChildren 4, children 8

default rel

extern malloc

section .text
global levelOrderNary
levelOrderNary:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rsi                ; returnSize
    mov     r13, rdx                ; returnColumnSizes
    mov     rbx, rdi

    test    rbx, rbx
    jnz     .go
    mov     dword [r12], 0
    xor     eax, eax
    mov     qword [r13], rax
    xor     eax, eax
    jmp     .out

.go:
    mov     dword [rel maxD429], 0
    lea     rdi, [rel cnt429]
    xor     eax, eax
    mov     ecx, 512
    rep stosd

    mov     rdi, rbx
    xor     esi, esi
    call    lvl_count

    mov     r14d, dword [rel maxD429]   ; 层数
    xor     r15d, r15d                  ; acc
    xor     ecx, ecx
.off_loop:
    cmp     ecx, r14d
    jge     .off_done
    lea     rdx, [rel off429]
    mov     dword [rdx + rcx*4], r15d
    lea     rdx, [rel cur429]
    mov     dword [rdx + rcx*4], 0
    lea     rdx, [rel cnt429]
    add     r15d, dword [rdx + rcx*4]
    inc     ecx
    jmp     .off_loop
.off_done:
    mov     edi, r15d
    shl     edi, 2
    mov     edi, edi
    call    malloc wrt ..plt
    mov     qword [rel pool429], rax

    mov     rdi, rbx
    xor     esi, esi
    call    lvl_fill

    mov     edi, r14d
    shl     edi, 3
    mov     edi, edi
    call    malloc wrt ..plt
    mov     qword [rel res429], rax
    mov     edi, r14d
    shl     edi, 2
    mov     edi, edi
    call    malloc wrt ..plt
    mov     qword [rel cols429], rax

    xor     ecx, ecx
.build:
    cmp     ecx, r14d
    jge     .built
    mov     rdx, qword [rel res429]
    lea     r9, [rel off429]
    mov     eax, dword [r9 + rcx*4]
    mov     r8, qword [rel pool429]
    lea     r8, [r8 + rax*4]
    mov     qword [rdx + rcx*8], r8
    mov     rdx, qword [rel cols429]
    lea     r9, [rel cnt429]
    mov     eax, dword [r9 + rcx*4]
    mov     dword [rdx + rcx*4], eax
    inc     ecx
    jmp     .build
.built:
    mov     dword [r12], r14d
    mov     rdx, qword [rel cols429]
    mov     qword [r13], rdx
    mov     rax, qword [rel res429]
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; rdi = node, esi = depth
lvl_count:
    test    rdi, rdi
    jz      .c_ret
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi

    lea     rcx, [rel cnt429]
    mov     eax, dword [rcx + r12*4]
    inc     eax
    mov     dword [rcx + r12*4], eax
    lea     eax, [r12 + 1]
    cmp     eax, dword [rel maxD429]
    jle     .c_nomax
    mov     dword [rel maxD429], eax
.c_nomax:
    mov     r13d, dword [rbx + 4]
    mov     r14, qword [rbx + 8]
    xor     r15d, r15d
.c_loop:
    cmp     r15d, r13d
    jge     .c_pop
    mov     rdi, qword [r14 + r15*8]
    lea     esi, [r12 + 1]
    call    lvl_count
    inc     r15d
    jmp     .c_loop
.c_pop:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
.c_ret:
    ret

; rdi = node, esi = depth
lvl_fill:
    test    rdi, rdi
    jz      .f_ret
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi

    lea     rdx, [rel off429]
    mov     eax, dword [rdx + r12*4]
    lea     rdx, [rel cur429]
    mov     ecx, dword [rdx + r12*4]
    add     eax, ecx
    inc     ecx
    mov     dword [rdx + r12*4], ecx
    mov     rdx, qword [rel pool429]
    mov     ecx, dword [rbx]
    mov     dword [rdx + rax*4], ecx

    mov     r13d, dword [rbx + 4]
    mov     r14, qword [rbx + 8]
    xor     r15d, r15d
.f_loop:
    cmp     r15d, r13d
    jge     .f_pop
    mov     rdi, qword [r14 + r15*8]
    lea     esi, [r12 + 1]
    call    lvl_fill
    inc     r15d
    jmp     .f_loop
.f_pop:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
.f_ret:
    ret

section .bss
cnt429:  resd 512
off429:  resd 512
cur429:  resd 512
maxD429: resd 1
pool429: resq 1
res429:  resq 1
cols429: resq 1

section .note.GNU-stack noalloc noexec nowrite progbits
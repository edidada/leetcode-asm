; LeetCode 2070. Most Beautiful Item for Each Query
; int *maximumBeauty(int **items, int itemsSize, int *itemsColSize,
;                    int *queries, int queriesSize, int *returnSize)
; 把 (price, beauty) 打包成 64 位 key 后插入排序，预处理价格前缀最大 beauty，
; 每个查询二分最后一个 price <= query 的物品。
;
; System V AMD64 ABI:
;   rdi = items, esi = itemsSize, rdx = itemsColSize,
;   rcx = queries, r8d = queriesSize, r9 = returnSize

default rel

section .bss
align 8
beauty_keys:
    resq 100000
beauty_best:
    resd 100000
beauty_result:
    resd 100000

section .text
global maximumBeauty
maximumBeauty:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rcx
    mov     r14d, r8d
    mov     r15, r9

    lea     r8, [rel beauty_keys]
    xor     ecx, ecx
.build_keys:
    cmp     ecx, r12d
    jge     .sort
    mov     rax, qword [rbx + rcx*8]
    movsxd  rdx, dword [rax]
    shl     rdx, 32
    mov     r9d, dword [rax + 4]
    or      rdx, r9
    mov     qword [r8 + rcx*8], rdx
    inc     ecx
    jmp     .build_keys

.sort:
    mov     ecx, 1
.outer:
    cmp     ecx, r12d
    jge     .prefix_setup
    mov     rdx, qword [r8 + rcx*8]
    mov     r9d, ecx
    dec     r9d
.inner:
    cmp     r9d, 0
    jl      .place
    mov     rax, qword [r8 + r9*8]
    cmp     rax, rdx
    jle     .place
    mov     qword [r8 + r9*8 + 8], rax
    dec     r9d
    jmp     .inner
.place:
    inc     r9d
    mov     qword [r8 + r9*8], rdx
    inc     ecx
    jmp     .outer

.prefix_setup:
    lea     r9, [rel beauty_best]
    xor     ecx, ecx
    xor     r10d, r10d
.prefix:
    cmp     ecx, r12d
    jge     .query_setup
    mov     eax, dword [r8 + rcx*8]
    cmp     eax, r10d
    jle     .prefix_store
    mov     r10d, eax
.prefix_store:
    mov     dword [r9 + rcx*4], r10d
    inc     ecx
    jmp     .prefix

.query_setup:
    lea     r10, [rel beauty_result]
    xor     ecx, ecx
.query_loop:
    cmp     ecx, r14d
    jge     .done
    mov     rax, qword [r13 + rcx*8]
    mov     r11d, dword [rax]
    xor     esi, esi
    mov     edi, r12d
.bs:
    cmp     esi, edi
    jge     .bs_done
    lea     eax, [rsi + rdi]
    shr     eax, 1
    mov     rdx, qword [r8 + rax*8]
    sar     rdx, 32
    cmp     edx, r11d
    jle     .go_right
    mov     edi, eax
    jmp     .bs
.go_right:
    lea     esi, [rax + 1]
    jmp     .bs
.bs_done:
    xor     eax, eax
    test    esi, esi
    jz      .store
    dec     esi
    mov     eax, dword [r9 + rsi*4]
.store:
    mov     dword [r10 + rcx*4], eax
    inc     ecx
    jmp     .query_loop

.done:
    mov     dword [r15], r14d
    mov     rax, r10
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 2070. Most Beautiful Item for Each Query
; int *maximumBeauty(int **items, int itemsSize, int *itemsColSize,
;                    int *queries, int queriesSize, int *returnSize)
; 把 (price, beauty) 打包成 64 位 key 排序，预处理价格前缀最大 beauty，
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

; void q_sift(unsigned long long *a, int start, int end)
q_sift:
    mov     eax, esi
    mov     r8, qword [rdi + rax*8]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10, qword [rdi + rcx*8]
    mov     r11, qword [rdi + r9*8]
    cmp     r11, r10
    jbe     .no_right
    mov     ecx, r9d
.no_right:
    mov     r10, qword [rdi + rcx*8]
    cmp     r8, r10
    jae     .place
    mov     qword [rdi + rax*8], r10
    mov     eax, ecx
    jmp     .loop
.place:
    mov     qword [rdi + rax*8], r8
    ret

; void q_sort(unsigned long long *a, int n)
q_sort:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    cmp     r12d, 2
    jl      .done
    mov     r13d, r12d
    shr     r13d, 1
    dec     r13d
.build:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    q_sift
    dec     r13d
    jns     .build
    mov     r13d, r12d
    dec     r13d
.extract:
    mov     rax, qword [rbx]
    mov     rcx, qword [rbx + r13*8]
    mov     qword [rbx], rcx
    mov     qword [rbx + r13*8], rax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    q_sift
    dec     r13d
    jnz     .extract
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

global maximumBeauty
maximumBeauty:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; items
    mov     r12d, esi               ; itemsSize
    mov     r13, rcx                ; queries
    mov     r14d, r8d               ; queriesSize
    mov     r15, r9                 ; returnSize

    lea     r8, [rel beauty_keys]
    xor     ecx, ecx
.build_keys:
    cmp     ecx, r12d
    jge     .sort
    mov     rax, qword [rbx + rcx*8]
    movsxd  rdx, dword [rax]        ; price
    shl     rdx, 32
    mov     r9d, dword [rax + 4]    ; beauty
    or      rdx, r9
    mov     qword [r8 + rcx*8], rdx
    inc     ecx
    jmp     .build_keys

.sort:
    lea     rdi, [rel beauty_keys]
    mov     esi, r12d
    call    q_sort

    ; 价格升序下的前缀最大 beauty
    lea     r8, [rel beauty_keys]
    lea     r9, [rel beauty_best]
    xor     ecx, ecx
    xor     r10d, r10d
.prefix:
    cmp     ecx, r12d
    jge     .queries
    mov     eax, dword [r8 + rcx*8]
    cmp     eax, r10d
    jle     .prefix_store
    mov     r10d, eax
.prefix_store:
    mov     dword [r9 + rcx*4], r10d
    inc     ecx
    jmp     .prefix

.queries:
    lea     r8, [rel beauty_keys]
    lea     r9, [rel beauty_best]
    lea     r10, [rel beauty_result]
    xor     ecx, ecx
.query_loop:
    cmp     ecx, r14d
    jge     .done
    mov     rax, qword [r13 + rcx*8]
    mov     r11d, dword [rax]       ; query price

    xor     esi, esi                ; lo
    mov     edi, r12d               ; hi
.bs:
    cmp     esi, edi
    jge     .bs_done
    lea     eax, [rsi + rdi]
    shr     eax, 1
    mov     rdx, qword [r8 + rax*8]
    sar     rdx, 32                 ; price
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

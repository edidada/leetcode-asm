; LeetCode 3275. K-th Nearest Obstacle Queries
; int *resultsArray(int **queries, int queriesSize, int *queriesColSize,
;                   int k, int *returnSize)
; 维护一个大小为 k 的大顶堆，保存目前最近的 k 个距离平方；
; 堆顶就是第 k 近的距离（不足 k 个时返回 -1）。
;
; System V AMD64 ABI: rdi = queries, esi = queriesSize, rdx = queriesColSize,
;                     ecx = k, r8 = returnSize, 返回值 rax

default rel

section .bss
align 16
kn_heap: resq 100000
kn_out:  resd 100000
kn_size: resd 1

section .text

; edi = 下标，向上调整
sift_up:
    lea     r8, [rel kn_heap]
.loop:
    test    edi, edi
    jz      .done
    mov     eax, edi
    dec     eax
    shr     eax, 1                  ; parent
    movsxd  r9, edi
    movsxd  r10, eax
    mov     r11, qword [r8 + r9*8]
    mov     rcx, qword [r8 + r10*8]
    cmp     r11, rcx
    jle     .done
    mov     qword [r8 + r9*8], rcx
    mov     qword [r8 + r10*8], r11
    mov     edi, eax
    jmp     .loop
.done:
    ret

; edi = 下标，向下调整
sift_down:
    lea     r8, [rel kn_heap]
    mov     esi, dword [rel kn_size]
.loop:
    lea     eax, [rdi + rdi + 1]
    cmp     eax, esi
    jge     .done
    mov     r9d, eax
    lea     edx, [rax + 1]
    cmp     edx, esi
    jge     .have
    movsxd  r10, eax
    movsxd  r11, edx
    mov     rcx, qword [r8 + r10*8]
    mov     rax, qword [r8 + r11*8]
    cmp     rax, rcx
    jle     .have
    mov     r9d, edx
.have:
    movsxd  r10, r9d
    movsxd  r11, edi
    mov     rax, qword [r8 + r10*8]
    mov     rcx, qword [r8 + r11*8]
    cmp     rax, rcx
    jle     .done
    mov     qword [r8 + r11*8], rax
    mov     qword [r8 + r10*8], rcx
    mov     edi, r9d
    jmp     .loop
.done:
    ret

global resultsArray
resultsArray:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r15d, ecx               ; k
    mov     rbx, rdi                ; queries
    mov     r12d, esi               ; queriesSize
    mov     dword [r8], esi         ; *returnSize

    lea     rdi, [rel kn_out]
    xor     eax, eax
    mov     ecx, r12d
    rep stosd
    lea     rdi, [rel kn_heap]
    xor     eax, eax
    mov     ecx, r15d
    rep stosq
    mov     dword [rel kn_size], 0

    xor     r13d, r13d              ; q
.loop:
    cmp     r13d, r12d
    jge     .done
    mov     rax, qword [rbx + r13*8]
    movsxd  r8, dword [rax]
    movsxd  r9, dword [rax + 4]
    imul    r8, r8
    imul    r9, r9
    add     r8, r9                  ; 距离平方

    mov     r14d, dword [rel kn_size]
    cmp     r14d, r15d
    jge     .full

    lea     rdi, [rel kn_heap]
    movsxd  rcx, r14d
    mov     qword [rdi + rcx*8], r8
    inc     r14d
    mov     dword [rel kn_size], r14d
    lea     edi, [r14 - 1]
    call    sift_up

    lea     rax, [rel kn_out]
    mov     ecx, -1
    cmp     r14d, r15d
    jne     .store
    lea     rdx, [rel kn_heap]
    mov     ecx, dword [rdx]
    jmp     .store

.full:
    lea     rdx, [rel kn_heap]
    cmp     r8, qword [rdx]
    jge     .ans_full
    mov     qword [rdx], r8
    xor     edi, edi
    call    sift_down
.ans_full:
    lea     rax, [rel kn_out]
    lea     rdx, [rel kn_heap]
    mov     ecx, dword [rdx]
.store:
    mov     dword [rax + r13*4], ecx
    inc     r13d
    jmp     .loop

.done:
    lea     rax, [rel kn_out]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

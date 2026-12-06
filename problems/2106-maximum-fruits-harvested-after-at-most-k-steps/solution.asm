; LeetCode 2106. Maximum Fruits Harvested After at Most K Steps
; int maxTotalFruits(int **fruits, int fruitsSize, int *fruitsColSize,
;                    int startPos, int k)
; 前缀和 + 双指针。覆盖区间 [l, r] 的最少步数为
;   (pos[r] - pos[l]) + min(|start - pos[l]|, |pos[r] - start|)
; 对每个右端点收缩左端点，使步数不超过 k，再用前缀和取水果数。
;
; System V AMD64 ABI: rdi = fruits, esi = fruitsSize, rdx = fruitsColSize
;                     ecx = startPos, r8d = k

default rel

section .bss
fruit_pref:
    resd 100005

section .text
global maxTotalFruits
maxTotalFruits:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; fruits
    mov     r13d, esi               ; n
    mov     r14d, ecx               ; startPos
    mov     r15d, r8d               ; k
    lea     rbp, [rel fruit_pref]

    ; prefix[i] = amount[0..i]
    xor     ecx, ecx
    xor     eax, eax
.pref_loop:
    cmp     ecx, r13d
    jge     .pref_done
    mov     rdx, qword [r12 + rcx*8]
    add     eax, dword [rdx + 4]
    mov     dword [rbp + rcx*4], eax
    inc     ecx
    jmp     .pref_loop
.pref_done:

    xor     ebx, ebx                ; l
    xor     r10d, r10d              ; r
    xor     r11d, r11d              ; best
.r_loop:
    cmp     r10d, r13d
    jge     .done
.shrink:
    cmp     ebx, r10d
    jg      .advance_r              ; 区间为空
    mov     rdx, qword [r12 + rbx*8]
    mov     r8d, dword [rdx]        ; pos[l]
    mov     rdx, qword [r12 + r10*8]
    mov     r9d, dword [rdx]        ; pos[r]
    mov     eax, r9d
    sub     eax, r8d                ; width
    ; dleft = |start - pos[l]|
    mov     ecx, r14d
    sub     ecx, r8d
    mov     edx, ecx
    sar     edx, 31
    xor     ecx, edx
    sub     ecx, edx
    ; dright = |start - pos[r]|
    mov     edx, r14d
    sub     edx, r9d
    mov     esi, edx
    sar     esi, 31
    xor     edx, esi
    sub     edx, esi
    cmp     ecx, edx
    cmovg   ecx, edx                ; min(dleft, dright)
    add     eax, ecx                ; cost
    cmp     eax, r15d
    jle     .window_ok
    inc     ebx
    jmp     .shrink
.window_ok:
    mov     eax, dword [rbp + r10*4]
    test    ebx, ebx
    jz      .no_sub
    mov     edx, dword [rbp + rbx*4 - 4]
    sub     eax, edx
.no_sub:
    cmp     eax, r11d
    cmovg   r11d, eax
.advance_r:
    inc     r10d
    jmp     .r_loop

.done:
    mov     eax, r11d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

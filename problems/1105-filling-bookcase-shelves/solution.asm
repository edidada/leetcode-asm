; LeetCode 1105. Filling Bookcase Shelves
; int minHeightShelves(int** books, int booksSize, int* booksColSize, int shelfWidth)
;
; dp[i] = 前 i 本书的最小总高度。枚举最后一层的起始书 j，
; 若 books[j..i-1] 的厚度和不超过 shelfWidth，则 dp[i] = min(dp[j] + max 高度)。

section .bss
align 4
bk_dp: resd 1005

section .text
global minHeightShelves
minHeightShelves:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, ecx
    lea     r14, [rel bk_dp]
    mov     dword [r14], 0

    mov     r8d, 1
.i:
    cmp     r8d, r12d
    jg      .id
    mov     r9d, 0x7fffffff
    xor     r10d, r10d
    xor     r11d, r11d
    mov     ecx, r8d
    dec     ecx
.j:
    test    ecx, ecx
    js      .jd
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    add     r10d, [rdx]
    cmp     r10d, r13d
    jg      .jd
    mov     eax, [rdx + 4]
    cmp     eax, r11d
    jle     .nh
    mov     r11d, eax
.nh:
    movsxd  rax, ecx
    mov     eax, [r14 + rax*4]
    add     eax, r11d
    cmp     eax, r9d
    jge     .nn
    mov     r9d, eax
.nn:
    dec     ecx
    jmp     .j
.jd:
    movsxd  rax, r8d
    mov     [r14 + rax*4], r9d
    inc     r8d
    jmp     .i
.id:
    movsxd  rax, r12d
    mov     eax, [r14 + rax*4]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
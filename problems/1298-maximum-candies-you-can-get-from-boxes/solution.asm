; LeetCode 1298. Maximum Candies You Can Get from Boxes
; int maxCandies(int** status, int statusSize, int* candies, int candiesSize,
;                int** keys, int keysSize, int* keysColSize,
;                int** containedBoxes, int containedSize, int* containedColSize,
;                int* initialBoxes, int initialSize)
;
; 反复扫描：手里有盒子（haveBox）且（本身开着 status=1 或有钥匙 unlocked）就打开，
; 打开后累加糖果、拿到钥匙和里面的盒子，直到一轮没有任何进展。

section .bss
align 16
arr98: resd 3000            ; have: +0, unlocked: +4000, opened: +8000

section .text
global maxCandies
maxCandies:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 96

    mov     [rsp+0], rdi              ; status
    mov     [rsp+8], rsi              ; n
    mov     [rsp+16], rdx             ; candies
    mov     [rsp+24], r8              ; keys
    mov     rax, [rbp+16]
    mov     [rsp+32], rax             ; keysColSize
    mov     rax, [rbp+24]
    mov     [rsp+40], rax             ; containedBoxes
    mov     rax, [rbp+40]
    mov     [rsp+48], rax             ; containedColSize
    mov     rax, [rbp+48]
    mov     [rsp+56], rax             ; initialBoxes
    mov     eax, [rbp+56]
    mov     [rsp+64], eax             ; initialSize
    mov     qword [rsp+72], 0         ; sum

    lea     r15, [rel arr98]
    mov     rdi, r15
    mov     ecx, 3000
    xor     eax, eax
    rep stosd

    ; 初始盒子
    mov     rsi, [rsp+56]
    mov     ecx, [rsp+64]
    xor     edx, edx
.ib:
    cmp     edx, ecx
    jge     .outer
    mov     eax, [rsi + rdx*4]
    mov     dword [r15 + rax*4], 1    ; haveBox
    inc     edx
    jmp     .ib

.outer:
    xor     r11d, r11d                ; progress
    xor     ecx, ecx                  ; b
.bl:
    cmp     ecx, [rsp+8]
    jge     .blend
    cmp     dword [r15 + rcx*4], 0
    je      .next
    cmp     dword [r15 + rcx*4 + 8000], 0
    jne     .next
    mov     r8, [rsp+0]
    mov     r8, [r8 + rcx*8]
    cmp     dword [r8], 1
    je      .take
    cmp     dword [r15 + rcx*4 + 4000], 0
    je      .next
.take:
    mov     dword [r15 + rcx*4 + 8000], 1
    mov     r11d, 1
    mov     r8, [rsp+16]
    movsxd  rax, ecx
    mov     r9d, [r8 + rax*4]
    movsxd  r9, r9d
    add     [rsp+72], r9

    ; 钥匙
    mov     r8, [rsp+24]
    movsxd  rax, ecx
    mov     rdx, [r8 + rax*8]
    mov     r9, [rsp+32]
    mov     r10d, [r9 + rax*4]
    xor     esi, esi
.k:
    cmp     esi, r10d
    jge     .kd
    mov     edi, [rdx + rsi*4]
    mov     dword [r15 + rdi*4 + 4000], 1
    mov     dword [r15 + rdi*4], 1
    inc     esi
    jmp     .k
.kd:
    ; 盒子里面
    mov     r8, [rsp+40]
    movsxd  rax, ecx
    mov     rdx, [r8 + rax*8]
    mov     r9, [rsp+48]
    mov     r10d, [r9 + rax*4]
    xor     esi, esi
.c:
    cmp     esi, r10d
    jge     .next
    mov     edi, [rdx + rsi*4]
    mov     dword [r15 + rdi*4], 1
    inc     esi
    jmp     .c
.next:
    inc     ecx
    jmp     .bl
.blend:
    test    r11d, r11d
    jnz     .outer

    mov     rax, [rsp+72]
    add     rsp, 96
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
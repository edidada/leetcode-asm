; LeetCode 3443. Maximum Manhattan Distance After K Changes
; int maxDistance(char *s, int k)
; For every prefix and every choice of target quadrant, moves pointing the
; wrong way can be flipped with the k changes.  If pos moves already point
; the right way and neg do not, the best distance is
; pos - neg + 2 * min(k, neg).
;
; System V AMD64 ABI: rdi = s, esi = k, return value eax

default rel

section .text
global maxDistance
maxDistance:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    xor     r8d, r8d                ; E
    xor     r9d, r9d                ; W
    xor     r10d, r10d              ; N
    xor     r11d, r11d              ; S
    xor     r12d, r12d              ; best
    xor     ecx, ecx                ; length of current prefix

.char_loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .done_chars
    cmp     al, 'N'
    je      .is_n
    cmp     al, 'S'
    je      .is_s
    cmp     al, 'E'
    je      .is_e
    inc     r9d                     ; W
    jmp     .next_char
.is_n:
    inc     r10d
    jmp     .next_char
.is_s:
    inc     r11d
    jmp     .next_char
.is_e:
    inc     r8d
.next_char:
    inc     ecx

    ; target (+, +): E and N are good
    mov     r13d, r8d
    add     r13d, r10d
    mov     r14d, ecx
    sub     r14d, r13d
    mov     eax, r14d
    cmp     eax, esi
    cmovg   eax, esi
    add     eax, eax
    sub     r13d, r14d
    add     eax, r13d
    cmp     eax, r12d
    cmovg   r12d, eax

    ; target (+, -): E and S are good
    mov     r13d, r8d
    add     r13d, r11d
    mov     r14d, ecx
    sub     r14d, r13d
    mov     eax, r14d
    cmp     eax, esi
    cmovg   eax, esi
    add     eax, eax
    sub     r13d, r14d
    add     eax, r13d
    cmp     eax, r12d
    cmovg   r12d, eax

    ; target (-, +): W and N are good
    mov     r13d, r9d
    add     r13d, r10d
    mov     r14d, ecx
    sub     r14d, r13d
    mov     eax, r14d
    cmp     eax, esi
    cmovg   eax, esi
    add     eax, eax
    sub     r13d, r14d
    add     eax, r13d
    cmp     eax, r12d
    cmovg   r12d, eax

    ; target (-, -): W and S are good
    mov     r13d, r9d
    add     r13d, r11d
    mov     r14d, ecx
    sub     r14d, r13d
    mov     eax, r14d
    cmp     eax, esi
    cmovg   eax, esi
    add     eax, eax
    sub     r13d, r14d
    add     eax, r13d
    cmp     eax, r12d
    cmovg   r12d, eax

    jmp     .char_loop

.done_chars:
    mov     eax, r12d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

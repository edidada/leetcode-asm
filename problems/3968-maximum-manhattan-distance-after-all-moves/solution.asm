; LeetCode 3968. Maximum Manhattan Distance After All Moves
; int maxDistance(char *moves)
; 每个 '_' 都能独立补在任意方向上，所以最大曼哈顿距离 = |U-D| + |L-R| + '_' 的个数。
;
; System V AMD64 ABI: rdi = moves

default rel

section .text
global maxDistance
maxDistance:
    xor     r8d, r8d                ; U
    xor     r9d, r9d                ; D
    xor     r10d, r10d              ; L
    xor     r11d, r11d              ; R
    xor     ecx, ecx                ; _
.loop:
    movzx   eax, byte [rdi]
    test    eax, eax
    jz      .done
    cmp     eax, 'U'
    je      .u
    cmp     eax, 'D'
    je      .d
    cmp     eax, 'L'
    je      .l
    cmp     eax, 'R'
    je      .r
    inc     ecx                     ; '_'
    jmp     .next
.u:
    inc     r8d
    jmp     .next
.d:
    inc     r9d
    jmp     .next
.l:
    inc     r10d
    jmp     .next
.r:
    inc     r11d
.next:
    inc     rdi
    jmp     .loop
.done:
    mov     eax, r8d
    sub     eax, r9d
    mov     edx, eax
    neg     edx
    cmp     eax, 0
    jge     .a1
    mov     eax, edx
.a1:
    mov     edx, r10d
    sub     edx, r11d
    mov     esi, edx
    neg     esi
    cmp     edx, 0
    jge     .a2
    mov     edx, esi
.a2:
    add     eax, edx
    add     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
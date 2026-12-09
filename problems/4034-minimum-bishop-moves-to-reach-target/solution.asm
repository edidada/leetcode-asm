; LeetCode 4034. Minimum Bishop Moves to Reach Target
; int minBishopMoves(int *source, int sourceSize, int *target, int targetSize)
; 象走斜线，同色才可达：同点 0 步；同一对角线 1 步；同色不同对角线 2 步；异色返回 -1。
;
; System V AMD64 ABI: rdi = source, esi = sourceSize, rdx = target, ecx = targetSize

default rel

section .text
global minBishopMoves
minBishopMoves:
    mov     r8d, [rdi]              ; sr
    mov     r9d, [rdi + 4]          ; sc
    mov     r10d, [rdx]             ; tr
    mov     r11d, [rdx + 4]         ; tc

    ; 颜色奇偶性：(r + c) 的奇偶必须一致
    mov     eax, r8d
    add     eax, r9d
    and     eax, 1
    mov     ecx, r10d
    add     ecx, r11d
    and     ecx, 1
    cmp     eax, ecx
    jne     .neg

    ; 同点
    cmp     r8d, r10d
    jne     .notsame
    cmp     r9d, r11d
    jne     .notsame
    xor     eax, eax
    ret
.notsame:
    ; 同一对角线：|dr| == |dc|
    mov     eax, r8d
    sub     eax, r10d
    mov     ecx, eax
    neg     ecx
    cmp     eax, 0
    jge     .a1
    mov     eax, ecx
.a1:
    mov     ecx, r9d
    sub     ecx, r11d
    mov     edx, ecx
    neg     edx
    cmp     ecx, 0
    jge     .a2
    mov     ecx, edx
.a2:
    cmp     eax, ecx
    jne     .two
    mov     eax, 1
    ret
.two:
    mov     eax, 2
    ret
.neg:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
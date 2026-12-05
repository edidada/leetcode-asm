; LeetCode 2833. Furthest Point From Origin
; int furthestDistanceFromOrigin(char *moves)
; 统计 L 与 R 的差值，下划线可以任意选择方向，因此答案 = |L - R| + 下划线数量。
;
; System V AMD64 ABI: rdi = moves, 返回值 eax

default rel

section .text
global furthestDistanceFromOrigin
furthestDistanceFromOrigin:
    xor     eax, eax                ; balance = L - R
    xor     ecx, ecx                ; underscores
    xor     edx, edx

.loop:
    movzx   edx, byte [rdi]
    test    dl, dl
    jz      .done
    cmp     dl, 'L'
    je      .left
    cmp     dl, 'R'
    je      .right
    inc     ecx                     ; '_'
    jmp     .next

.left:
    inc     eax
    jmp     .next

.right:
    dec     eax

.next:
    inc     rdi
    jmp     .loop

.done:
    mov     edx, eax
    sar     edx, 31                 ; mask = balance >> 31
    xor     eax, edx
    sub     eax, edx                ; eax = |balance|
    add     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

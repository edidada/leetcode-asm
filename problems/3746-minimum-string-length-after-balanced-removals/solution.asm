; LeetCode 3746. Minimum String Length After Balanced Removals
; int minLengthAfterRemovals(char *s)
; 任意数量相等的 a/b 都能被删掉，最终只剩数量较多那一种的差值。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global minLengthAfterRemovals
minLengthAfterRemovals:
    xor     r8d, r8d                ; a 的个数
    xor     r9d, r9d                ; b 的个数
.loop:
    movzx   eax, byte [rdi]
    test    eax, eax
    jz      .done
    cmp     eax, 97                 ; 'a'
    jne     .b
    inc     r8d
    jmp     .next
.b:
    inc     r9d
.next:
    inc     rdi
    jmp     .loop
.done:
    mov     eax, r8d
    sub     eax, r9d
    mov     ecx, eax
    sar     ecx, 31
    xor     eax, ecx
    sub     eax, ecx                ; |a - b|
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

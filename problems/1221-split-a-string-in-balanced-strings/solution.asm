; LeetCode 1221. Split a String in Balanced Strings
; int balancedStringSplit(char *s)
; 用 balance 记录 L 与 R 的数量差，每当 balance 回到 0 就切分一次。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global balancedStringSplit
balancedStringSplit:
    xor     eax, eax                ; balance
    xor     ecx, ecx                ; 结果
.loop:
    movzx   edx, byte [rdi]
    test    edx, edx
    jz      .done
    cmp     edx, 'L'
    jne     .is_r
    inc     eax
    jmp     .check
.is_r:
    dec     eax
.check:
    test    eax, eax
    jnz     .next
    inc     ecx
.next:
    inc     rdi
    jmp     .loop
.done:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

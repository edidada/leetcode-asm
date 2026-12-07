; LeetCode 2546. Apply Bitwise Operations to Make Strings Equal
; bool makeStringsEqual(char *s, char *target)
; 若 s 与 target 都含 '1'，或者都不含 '1'（全为 '0'），则可变成相同；
; 只有一个串含 '1' 时无法完成转换。
;
; System V AMD64 ABI: rdi = s, rsi = target, 返回值 al

default rel

section .text
global makeStringsEqual
makeStringsEqual:
    xor     eax, eax                ; bit0: s 有 1, bit1: target 有 1
    xor     ecx, ecx
.loop:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    cmp     dl, '1'
    jne     .s_done
    or      eax, 1
.s_done:
    mov     dl, byte [rsi + rcx]
    cmp     dl, '1'
    jne     .next
    or      eax, 2
.next:
    inc     ecx
    jmp     .loop
.done:
    cmp     eax, 1
    je      .false
    cmp     eax, 2
    je      .false
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

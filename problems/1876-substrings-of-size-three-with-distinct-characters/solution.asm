; LeetCode 1876. Substrings of Size Three with Distinct Characters
; int countGoodSubstrings(char *s)
; 枚举每个长度为 3 的窗口，检查三个字符是否互不相同。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global countGoodSubstrings
countGoodSubstrings:
    xor     eax, eax                ; 好子串个数
    xor     ecx, ecx                ; 窗口起点

.loop:
    mov     r8b, byte [rdi + rcx]
    test    r8b, r8b
    jz      .done
    mov     r9b, byte [rdi + rcx + 1]
    test    r9b, r9b
    jz      .done
    mov     dl, byte [rdi + rcx + 2]
    test    dl, dl
    jz      .done

    cmp     r8b, r9b
    je      .next
    cmp     r8b, dl
    je      .next
    cmp     r9b, dl
    je      .next
    inc     eax

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

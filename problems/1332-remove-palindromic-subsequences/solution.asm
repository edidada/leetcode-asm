; LeetCode 1332. Remove Palindromic Subsequences
; int removePalindromeSub(char *s)
; 空串返回 0；本身是回文串返回 1；否则返回 2
; （因为只含 'a'、'b'，可以先删掉所有 'a'，再删掉所有 'b'）。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global removePalindromeSub
removePalindromeSub:
    xor     ecx, ecx
.length:
    cmp     byte [rdi + rcx], 0
    je      .length_done
    inc     ecx
    jmp     .length

.length_done:
    test    ecx, ecx
    jz      .zero

    xor     edx, edx                ; 左指针
    mov     r8d, ecx
    dec     r8d                     ; 右指针
.check:
    cmp     edx, r8d
    jge     .one
    mov     al, byte [rdi + rdx]
    cmp     al, byte [rdi + r8]
    jne     .two
    inc     edx
    dec     r8d
    jmp     .check

.zero:
    xor     eax, eax
    ret
.one:
    mov     eax, 1
    ret
.two:
    mov     eax, 2
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

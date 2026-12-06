; LeetCode 541. Reverse String II
; char *reverseStr(char *s, int k)
; 以 2k 为块原地反转每块的前 min(k, 剩余) 个字符，直接返回原指针。
;
; System V AMD64 ABI

default rel

section .text
global reverseStr
reverseStr:
    xor     eax, eax
.slen:
    cmp     byte [rdi + rax], 0
    je      .got
    inc     eax
    jmp     .slen
.got:
    mov     r8d, eax
    xor     r9d, r9d
.outer:
    cmp     r9d, r8d
    jge     .done
    mov     r10d, r9d
    add     r10d, esi
    cmp     r10d, r8d
    jle     .have_end
    mov     r10d, r8d
.have_end:
    mov     r11d, r9d
    dec     r10d
.rev:
    cmp     r11d, r10d
    jge     .next_block
    mov     al, byte [rdi + r11]
    mov     dl, byte [rdi + r10]
    mov     byte [rdi + r11], dl
    mov     byte [rdi + r10], al
    inc     r11d
    dec     r10d
    jmp     .rev
.next_block:
    mov     eax, esi
    shl     eax, 1
    add     r9d, eax
    jmp     .outer
.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

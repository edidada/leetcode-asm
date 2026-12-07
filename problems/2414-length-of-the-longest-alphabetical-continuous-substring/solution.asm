; LeetCode 2414. Length of the Longest Alphabetical Continuous Substring
; int longestContinuousSubstring(char *s)
; 扫描字符串，若当前字符正好是前一个字符加一，则当前长度加一，否则重置。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global longestContinuousSubstring
longestContinuousSubstring:
    mov     al, byte [rdi]
    test    al, al
    jz      .empty

    mov     r8d, 1                  ; 最优长度
    mov     r9d, 1                  ; 当前长度
    mov     r10d, 1                 ; 下标
.loop:
    movzx   eax, byte [rdi + r10]
    test    al, al
    jz      .done
    movzx   ecx, byte [rdi + r10 - 1]
    inc     ecx
    cmp     eax, ecx
    jne     .reset
    inc     r9d
    jmp     .check
.reset:
    mov     r9d, 1
.check:
    cmp     r9d, r8d
    jle     .next
    mov     r8d, r9d
.next:
    inc     r10d
    jmp     .loop
.done:
    mov     eax, r8d
    ret
.empty:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

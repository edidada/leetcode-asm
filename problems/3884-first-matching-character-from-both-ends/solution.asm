; LeetCode 3884. First Matching Character From Both Ends
; int firstMatchingIndex(char *s)
; 求长度 n，然后 i 从 0 开始比较 s[i] 与 s[n-1-i]，直到两端越过中点。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global firstMatchingIndex
firstMatchingIndex:
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .scan
    inc     ecx
    jmp     .len
.scan:
    mov     r8d, ecx
    dec     r8d                     ; 对称下标 j
    xor     ecx, ecx
.each:
    cmp     ecx, r8d
    jg      .none
    movzx   eax, byte [rdi + rcx]
    movsxd  rdx, r8d
    movzx   edx, byte [rdi + rdx]
    cmp     eax, edx
    je      .out
    inc     ecx
    dec     r8d
    jmp     .each
.none:
    mov     ecx, -1
.out:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 2730. Find the Longest Semi-Repetitive Substring
; int longestSemiRepetitiveSubstring(char* s)
;
; 滑动窗口，窗口内「相邻相等」的对数不超过 1。

section .text
global longestSemiRepetitiveSubstring
longestSemiRepetitiveSubstring:
    push    rbx
    mov     rbx, rdi
    xor     ecx, ecx
.len:
    cmp     byte [rbx + rcx], 0
    je      .lend
    inc     ecx
    jmp     .len
.lend:
    mov     r8d, ecx                ; n
    xor     eax, eax                ; best
    xor     r9d, r9d                ; left
    xor     r10d, r10d              ; right
    xor     r11d, r11d              ; 窗口内相等对数
.r:
    cmp     r10d, r8d
    jge     .rd
    cmp     r10d, r9d
    jle     .add
    mov     edx, r10d
    dec     edx
    movzx   esi, byte [rbx + rdx]
    movzx   edi, byte [rbx + r10]
    cmp     esi, edi
    jne     .add
    inc     r11d
.w:
    cmp     r11d, 1
    jle     .add
    mov     edx, r9d
    inc     edx
    movzx   esi, byte [rbx + r9]
    movzx   edi, byte [rbx + rdx]
    cmp     esi, edi
    jne     .wl
    dec     r11d
.wl:
    inc     r9d
    jmp     .w
.add:
    mov     edx, r10d
    sub     edx, r9d
    inc     edx
    cmp     edx, eax
    jle     .nx
    mov     eax, edx
.nx:
    inc     r10d
    jmp     .r
.rd:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 696. Count Binary Substrings
; int countBinarySubstrings(char *s)
; 统计连续相同字符的每一段长度，相邻两段贡献 min(前一段, 当前段) 个合法子串。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global countBinarySubstrings
countBinarySubstrings:
    xor     eax, eax
    xor     r8d, r8d
    xor     r9d, r9d
    movsx   r10d, byte [rdi]
    test    r10d, r10d
    jz      .done
    mov     r9d, 1
    mov     ecx, 1
.loop:
    movsx   edx, byte [rdi + rcx]
    test    edx, edx
    jz      .end
    cmp     edx, r10d
    jne     .newrun
    inc     r9d
    jmp     .next
.newrun:
    mov     r11d, r8d
    cmp     r11d, r9d
    jle     .a1
    mov     r11d, r9d
.a1:
    add     eax, r11d
    mov     r8d, r9d
    mov     r9d, 1
    mov     r10d, edx
.next:
    inc     ecx
    jmp     .loop
.end:
    mov     r11d, r8d
    cmp     r11d, r9d
    jle     .a2
    mov     r11d, r9d
.a2:
    add     eax, r11d
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

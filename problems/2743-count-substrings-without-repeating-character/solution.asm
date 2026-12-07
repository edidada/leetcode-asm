; LeetCode 2743. Count Substrings Without Repeating Character
; int numberOfSpecialSubstrings(char *s)
; 滑动窗口：记录每个字符上一次出现的位置，窗口左端只能右移。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
align 4
sub_last_pos:
    resd 128

section .text
global numberOfSpecialSubstrings
numberOfSpecialSubstrings:
    lea     r8, [rel sub_last_pos]
    xor     ecx, ecx
.zero:
    cmp     ecx, 128
    jge     .init
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.init:
    xor     eax, eax                ; 答案
    xor     ecx, ecx                ; left
    xor     edx, edx                ; right
.loop:
    movzx   r9d, byte [rdi + rdx]
    mov     r10d, dword [r8 + r9*4] ; 上一次出现位置 + 1
    cmp     r10d, ecx
    jle     .no_shift
    mov     ecx, r10d               ; left = max(left, last + 1)
.no_shift:
    mov     r11d, edx
    sub     r11d, ecx
    inc     r11d
    add     eax, r11d               ; 以 right 结尾的合法子串数
    lea     r10d, [rdx + 1]
    mov     dword [r8 + r9*4], r10d
    inc     edx
    cmp     byte [rdi + rdx], 0
    jne     .loop
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

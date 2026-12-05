; LeetCode 3442. Maximum Difference Between Even and Odd Frequency I
; int maxDifference(char *s)
; 统计每个字母的频次，答案为「最大奇频次 - 最小偶频次」。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
align 4
letter_counts:
    resd 26

section .text
global maxDifference
maxDifference:
    lea     r8, [rel letter_counts]
    xor     ecx, ecx
.zero:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, 26
    jl      .zero

    xor     ecx, ecx
.count:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    je      .scan
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.scan:
    mov     r9d, -1                 ; 最大奇频次
    mov     r10d, 0x7fffffff        ; 最小偶频次
    xor     ecx, ecx
.scan_loop:
    cmp     ecx, 26
    jge     .done
    mov     eax, dword [r8 + rcx*4]
    test    eax, eax
    je      .next
    test    eax, 1
    jz      .even
    cmp     eax, r9d
    cmovg   r9d, eax
    jmp     .next
.even:
    cmp     eax, r10d
    cmovl   r10d, eax
.next:
    inc     ecx
    jmp     .scan_loop

.done:
    mov     eax, r9d
    sub     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

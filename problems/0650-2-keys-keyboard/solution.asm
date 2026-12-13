; LeetCode 650. 2 Keys Keyboard
; int minSteps(int n)
; dp[i] = min(dp[i/j] + j)，j 取 i 的所有真因数；dp[1] = 0。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global minSteps
minSteps:
    cmp     edi, 1
    jle     .zero
    lea     r9, [rel dp650]
    mov     dword [r9 + 4], 0
    mov     ecx, 2
.outer:
    cmp     ecx, edi
    jg      .done
    movsxd  rax, ecx
    mov     [r9 + rax*4], ecx
    mov     r8d, 2
.inner:
    cmp     r8d, ecx
    jge     .nexti
    mov     eax, ecx
    xor     edx, edx
    div     r8d
    test    edx, edx
    jnz     .nextj
    movsxd  r10, eax
    movsxd  r11, ecx
    mov     eax, [r9 + r10*4]
    add     eax, r8d
    cmp     eax, [r9 + r11*4]
    jge     .nextj
    mov     [r9 + r11*4], eax
.nextj:
    inc     r8d
    jmp     .inner
.nexti:
    inc     ecx
    jmp     .outer
.done:
    movsxd  rax, edi
    mov     eax, [r9 + rax*4]
    ret
.zero:
    xor     eax, eax
    ret

section .bss
dp650: resd 1024

section .note.GNU-stack noalloc noexec nowrite progbits
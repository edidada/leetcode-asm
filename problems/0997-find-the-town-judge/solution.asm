; LeetCode 997. Find the Town Judge
; int findJudge(int n, int **trust, int trustSize, int *trustColSize)
; 法官的入度减出度为 n-1。
;
; System V AMD64 ABI: edi = n, rsi = trust, edx = trustSize, rcx = trustColSize

default rel

section .bss
align 4
judge_balance:
    resd 1001

section .text
global findJudge
findJudge:
    lea     r8, [rel judge_balance]
    xor     eax, eax
.zero:
    cmp     eax, edi
    jg      .scan_trust
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.scan_trust:
    xor     eax, eax
.loop:
    cmp     eax, edx
    jge     .find
    mov     r9, qword [rsi + rax*8]
    mov     r10d, dword [r9]
    mov     r11d, dword [r9 + 4]
    dec     dword [r8 + r10*4]
    inc     dword [r8 + r11*4]
    inc     eax
    jmp     .loop

.find:
    lea     r9d, [rdi - 1]
    mov     eax, 1
.find_loop:
    cmp     eax, edi
    jg      .none
    cmp     dword [r8 + rax*4], r9d
    je      .done
    inc     eax
    jmp     .find_loop

.done:
    ret

.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 279. Perfect Squares
; int numSquares(int n)
; 完全背包 DP。
;
; System V AMD64 ABI: edi = n

default rel

section .bss
align 8
ps_dp:
    resd 100001

section .text
global numSquares
numSquares:
    lea     r8, [rel ps_dp]
    mov     dword [r8], 0
    mov     ecx, 1
.i:
    cmp     ecx, edi
    jg      .done
    mov     dword [r8 + rcx * 4], 100000000
    mov     r9d, 1
.j:
    mov     eax, r9d
    imul    eax, r9d
    cmp     eax, ecx
    jg      .next_i
    mov     r10d, ecx
    sub     r10d, eax
    mov     eax, dword [r8 + r10 * 4]
    inc     eax
    cmp     eax, dword [r8 + rcx * 4]
    jge     .j_next
    mov     dword [r8 + rcx * 4], eax
.j_next:
    inc     r9d
    jmp     .j
.next_i:
    inc     ecx
    jmp     .i
.done:
    mov     eax, dword [r8 + rdi * 4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

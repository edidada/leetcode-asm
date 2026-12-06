; LeetCode 2110. Number of Smooth Descent Periods of a Stock
; long long getDescentPeriods(int *prices, int pricesSize)
; 一段长度为 L 的连续平滑下降序列贡献 L*(L+1)/2 个周期。
;
; System V AMD64 ABI: rdi = prices, esi = pricesSize

default rel

section .text
global getDescentPeriods
getDescentPeriods:
    xor     eax, eax                ; total
    test    esi, esi
    jle     .done
    mov     edx, 1                  ; current run length
    mov     ecx, 1                  ; i
.loop:
    cmp     ecx, esi
    jge     .finish
    mov     r8d, dword [rdi + rcx*4 - 4]
    dec     r8d                     ; prices[i-1] - 1
    cmp     dword [rdi + rcx*4], r8d
    jne     .break_run
    inc     edx
    inc     ecx
    jmp     .loop
.break_run:
    mov     r8, rdx
    inc     r8
    imul    r8, rdx
    shr     r8, 1
    add     rax, r8
    mov     edx, 1
    inc     ecx
    jmp     .loop
.finish:
    mov     r8, rdx
    inc     r8
    imul    r8, rdx
    shr     r8, 1
    add     rax, r8
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

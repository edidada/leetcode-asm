; LeetCode 204. Count Primes
; int countPrimes(int n)
; 埃氏筛：从 2 开始把倍数标记为合数，最后统计未标记个数。
;
; System V AMD64 ABI

default rel

section .bss
cp_sieve:
    resb 5000016

section .text
global countPrimes
countPrimes:
    push    rbx
    push    r12
    push    r13
    mov     r12d, edi
    cmp     r12d, 2
    jle     .zero
    lea     rbx, [rel cp_sieve]
    xor     ecx, ecx
.clr:
    cmp     ecx, r12d
    jge     .clr_done
    mov     byte [rbx + rcx], 0
    inc     ecx
    jmp     .clr
.clr_done:
    mov     ecx, 2
.outer:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, r12d
    jge     .count_setup
    cmp     byte [rbx + rcx], 0
    jne     .next_i
    mov     r8d, eax
.mark:
    cmp     r8d, r12d
    jge     .next_i
    mov     byte [rbx + r8], 1
    add     r8d, ecx
    jmp     .mark
.next_i:
    inc     ecx
    jmp     .outer
.count_setup:
    xor     eax, eax
    mov     ecx, 2
.count:
    cmp     ecx, r12d
    jge     .done
    cmp     byte [rbx + rcx], 0
    jne     .c_next
    inc     eax
.c_next:
    inc     ecx
    jmp     .count
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

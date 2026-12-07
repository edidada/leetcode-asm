; LeetCode 3747. Count Distinct Integers After Removing Zeros
; long long countDistinctIntegers(long long n)
; 去零后的结果恰好是不含 0 的正整数，因此答案是 ≤ n 且十进制不含 0 的整数个数（按位计数）。
;
; System V AMD64 ABI

default rel

section .text
global countDistinctIntegers
countDistinctIntegers:
    ; 提取十进制各位（低位在前）到栈上
    sub     rsp, 64
    mov     rax, rdi
    mov     r9, 10
    xor     ecx, ecx
.split:
    test    rax, rax
    jz      .split_done
    xor     edx, edx
    div     r9
    mov     dword [rsp + rcx * 4], edx
    inc     ecx
    jmp     .split
.split_done:
    mov     r8d, ecx
    ; 统计 9^1 + ... + 9^(L-1)
    xor     r10, r10
    mov     rax, 9
    mov     ecx, 1
.short:
    cmp     ecx, r8d
    jge     .short_done
    add     r10, rax
    imul    rax, 9
    inc     ecx
    jmp     .short
.short_done:
    xor     ecx, ecx
.main:
    cmp     ecx, r8d
    jge     .final
    mov     eax, r8d
    dec     eax
    sub     eax, ecx
    mov     edi, dword [rsp + rax * 4]
    test    edi, edi
    jz      .ret
    mov     r11, 1
    mov     r9d, eax
.pow_loop:
    test    r9d, r9d
    jz      .pow_done
    imul    r11, 9
    dec     r9d
    jmp     .pow_loop
.pow_done:
    dec     edi
    imul    rdi, r11
    add     r10, rdi
    inc     ecx
    jmp     .main
.final:
    inc     r10
.ret:
    mov     rax, r10
    add     rsp, 64
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

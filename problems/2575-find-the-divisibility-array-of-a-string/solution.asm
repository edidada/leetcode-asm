; LeetCode 2575. Find the Divisibility Array of a String
; int *divisibilityArray(char *word, int m, int *returnSize)
; 逐位维护当前前缀对 m 的余数 rem：rem = (rem * 10 + digit) % m。
; rem 为 0 时该位置答案为 1，否则为 0。结果写入静态缓冲区。
;
; System V AMD64 ABI: rdi = word, esi = m, rdx = returnSize

default rel

section .bss
align 4
dv_res:
    resd 100005

section .text
global divisibilityArray
divisibilityArray:
    push    r12
    mov     r12, rdx                ; returnSize
    lea     r8, [rel dv_res]
    xor     ecx, ecx                ; 下标
    xor     r9d, r9d                ; 余数
.loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .done
    sub     eax, '0'
    mov     r10, r9
    imul    r10, r10, 10
    add     r10, rax                ; rem * 10 + digit
    mov     rax, r10
    xor     edx, edx
    mov     r11d, esi               ; m
    div     r11
    mov     r9, rdx                 ; 新余数
    xor     eax, eax
    test    r9, r9
    jnz     .store
    mov     eax, 1
.store:
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .loop
.done:
    mov     dword [r12], ecx
    mov     rax, r8
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

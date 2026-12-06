; LeetCode 1759. Count Number of Homogenous Substrings
; int countHomogenous(char *s)
; 对每个由相同字符组成的连续段，长度 L 的贡献是 L*(L+1)/2。
; 累加时对 1e9+7 取模。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global countHomogenous
countHomogenous:
    xor     r8d, r8d                ; result
    xor     ecx, ecx                ; i

.loop:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .done
    xor     edx, edx                ; run length

.run:
    mov     r9b, byte [rdi + rcx]
    cmp     r9b, al
    jne     .end_run
    inc     edx
    inc     ecx
    jmp     .run

.end_run:
    mov     eax, edx
    inc     eax
    imul    rax, rdx                ; L * (L + 1)
    shr     rax, 1
    add     r8, rax
    mov     r10, 1000000007
    mov     rax, r8
    xor     edx, edx
    div     r10
    mov     r8, rdx
    jmp     .loop

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

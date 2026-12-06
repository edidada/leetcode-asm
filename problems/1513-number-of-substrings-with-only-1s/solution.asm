; LeetCode 1513. Number of Substrings With Only 1s
; int numSub(char *s)
; 统计每段连续 1 的长度 L，该段贡献 L*(L+1)/2 个子串；最后对 1e9+7 取模。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global numSub
numSub:
    xor     eax, eax                ; 64 位累计答案
    xor     ecx, ecx                ; 下标
    xor     r8d, r8d                ; 当前连续 1 的长度
.loop:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .flush_end
    cmp     dl, '1'
    jne     .flush
    inc     r8d
    inc     ecx
    jmp     .loop

.flush:
    test    r8d, r8d
    jz      .flush_next
    mov     r9, r8
    inc     r9
    imul    r9, r8
    shr     r9, 1
    add     rax, r9
.flush_next:
    xor     r8d, r8d
    inc     ecx
    jmp     .loop

.flush_end:
    test    r8d, r8d
    jz      .finish
    mov     r9, r8
    inc     r9
    imul    r9, r8
    shr     r9, 1
    add     rax, r9
.finish:
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 1247. Minimum Swaps to Make Strings Equal
; int minimumSwap(char* s1, char* s2)
;
; 统计错位类型：xy = (s1[i]='x', s2[i]='y')，yx 反之。
; 两个同型错位一次交换可以修好一对；两个异型错位需要两次交换。
; 所以 xy、yx 必须同奇偶，否则无解。

section .text
global minimumSwap
minimumSwap:
    xor     r8d, r8d                  ; xy
    xor     r9d, r9d                  ; yx
    xor     ecx, ecx
.l:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    je      .d
    movzx   edx, byte [rsi + rcx]
    cmp     al, dl
    je      .n
    cmp     al, 120                   ; 'x'
    jne     .yx
    inc     r8d
    jmp     .n
.yx:
    inc     r9d
.n:
    inc     ecx
    jmp     .l
.d:
    mov     eax, r8d
    and     eax, 1
    mov     ecx, r9d
    and     ecx, 1
    cmp     eax, ecx
    jne     .bad
    ; ans = xy/2 + yx/2 + 2*(xy&1)
    mov     eax, r8d
    shr     eax, 1
    mov     ecx, r9d
    shr     ecx, 1
    add     eax, ecx
    mov     ecx, r8d
    and     ecx, 1
    add     ecx, ecx
    add     eax, ecx
    ret
.bad:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
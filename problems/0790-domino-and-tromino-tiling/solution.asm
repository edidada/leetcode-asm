; LeetCode 790. Domino and Tromino Tiling
; int numTilings(int n)
;
; dp[0]=1, dp[1]=1, dp[2]=2, dp[i]=2*dp[i-1]+dp[i-3]，取模 1e9+7。

%define MOD 1000000007

section .text
global numTilings
numTilings:
    cmp     edi, 0
    jne     .n1
    mov     eax, 1
    ret
.n1:
    cmp     edi, 1
    jne     .n2
    mov     eax, 1
    ret
.n2:
    cmp     edi, 2
    jne     .big
    mov     eax, 2
    ret
.big:
    mov     r8d, 1             ; dp[i-3]
    mov     r9d, 1             ; dp[i-2]
    mov     r10d, 2            ; dp[i-1]
    mov     r11d, 3            ; i
.l:
    cmp     r11d, edi
    jg      .done
    mov     eax, r10d
    add     eax, r10d
    add     eax, r8d
    xor     edx, edx
    mov     ecx, MOD
    div     ecx
    mov     eax, edx
    mov     r8d, r9d
    mov     r9d, r10d
    mov     r10d, eax
    inc     r11d
    jmp     .l
.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
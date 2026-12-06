; LeetCode 2266. Count Number of Texts
; int countNumberOfTexts(char *pressedKeys)
; 动态规划。dp[i] 表示前 i 次按键对应的文本数。
; 若末尾连续相同字符，则可以按 1、2、3 个一组；
; 对 '7' 和 '9' 还可以按 4 个一组。
;
; dp[i] = dp[i-1]
;        + (相同 2 个) dp[i-2]
;        + (相同 3 个) dp[i-3]
;        + (相同 4 个且末位是 7 或 9) dp[i-4]
; 每次加法后对 1000000007 取模。
;
; System V AMD64 ABI: rdi = pressedKeys, 返回值 eax

default rel

section .bss
align 4
texts_dp:
    resd 100001

section .text
global countNumberOfTexts
countNumberOfTexts:
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len

.len_done:
    test    ecx, ecx
    jz      .zero

    lea     r8, [rel texts_dp]
    mov     dword [r8], 1               ; dp[0] = 1
    mov     r9d, 1                      ; i = 1

.loop:
    cmp     r9d, ecx
    jg      .done
    mov     eax, dword [r8 + r9*4 - 4]  ; dp[i-1]

    cmp     r9d, 2
    jl      .chk3
    mov     dl, byte [rdi + r9 - 1]
    cmp     dl, byte [rdi + r9 - 2]
    jne     .chk3
    add     eax, dword [r8 + r9*4 - 8]
    cmp     eax, 1000000007
    jb      .chk3
    sub     eax, 1000000007

.chk3:
    cmp     r9d, 3
    jl      .chk4
    mov     dl, byte [rdi + r9 - 1]
    cmp     dl, byte [rdi + r9 - 2]
    jne     .chk4
    cmp     dl, byte [rdi + r9 - 3]
    jne     .chk4
    add     eax, dword [r8 + r9*4 - 12]
    cmp     eax, 1000000007
    jb      .chk4
    sub     eax, 1000000007

.chk4:
    cmp     r9d, 4
    jl      .store
    mov     dl, byte [rdi + r9 - 1]
    cmp     dl, byte [rdi + r9 - 2]
    jne     .store
    cmp     dl, byte [rdi + r9 - 3]
    jne     .store
    cmp     dl, byte [rdi + r9 - 4]
    jne     .store
    cmp     dl, '7'
    je      .add4
    cmp     dl, '9'
    jne     .store
.add4:
    add     eax, dword [r8 + r9*4 - 16]
    cmp     eax, 1000000007
    jb      .store
    sub     eax, 1000000007

.store:
    mov     dword [r8 + r9*4], eax
    inc     r9d
    jmp     .loop

.done:
    mov     eax, dword [r8 + rcx*4]
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 2466. Count Ways To Build Good Strings
; int countGoodStrings(int low, int high, int zero, int one)
; dp[i] 表示构造出长度 i 的方案数：
;   dp[i] = dp[i - zero] + dp[i - one]   （下标非负时）
; 答案为 dp[low] + ... + dp[high]，所有加法对 1e9+7 取模。
;
; System V AMD64 ABI:
;   edi = low, esi = high, edx = zero, ecx = one

default rel

section .bss
align 4
cgs_dp:
    resd 100005

section .text
global countGoodStrings
countGoodStrings:
    push    rbx
    mov     ebx, edi                ; low
    lea     r8, [rel cgs_dp]
    mov     dword [r8], 1           ; dp[0] = 1
    mov     r9d, 1                  ; i
    mov     r10d, 1000000007        ; MOD
    xor     r11d, r11d              ; total

.loop:
    cmp     r9d, esi
    jg      .done
    xor     eax, eax

    cmp     r9d, edx
    jl      .no_zero
    mov     edi, r9d
    sub     edi, edx
    add     eax, dword [r8 + rdi*4]
    cmp     eax, r10d
    jl      .no_zero
    sub     eax, r10d
.no_zero:
    cmp     r9d, ecx
    jl      .no_one
    mov     edi, r9d
    sub     edi, ecx
    add     eax, dword [r8 + rdi*4]
    cmp     eax, r10d
    jl      .no_one
    sub     eax, r10d
.no_one:
    mov     dword [r8 + r9*4], eax

    cmp     r9d, ebx
    jl      .next
    add     r11, rax
    cmp     r11, r10
    jl      .next
    sub     r11, r10
.next:
    inc     r9d
    jmp     .loop

.done:
    mov     eax, r11d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

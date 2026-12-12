; LeetCode 1218. Longest Arithmetic Subsequence of Given Difference
; int longestSubsequence(int* arr, int arrSize, int difference)
;
; dp[v] = 以值 v 结尾的最长等差子序列长度。
; 顺序扫描：dp[arr[i]] = dp[arr[i]-difference] + 1（查不到就当 0）。
; 值域 [-1e4, 1e4]，用偏移数组直接寻址。

section .bss
align 8
ls_dp: resd 40015

section .text
global longestSubsequence
longestSubsequence:
    push    rbx
    push    r12
    push    r13

    mov     rbx, rdi                  ; arr
    mov     r12d, esi                 ; n
    movsxd  r13, edx                 ; difference
    lea     rdi, [rel ls_dp]
    mov     ecx, 40015
    xor     eax, eax
    rep stosd

    xor     r8d, r8d                  ; 答案
    xor     ecx, ecx
.l:
    cmp     ecx, r12d
    jge     .d
    movsxd  r9, ecx
    movsxd  rax, dword [rbx + r9*4]   ; v
    mov     r10, rax
    sub     r10, r13                  ; prev
    mov     edx, 1
    cmp     r10, -20005
    jl      .noprev
    cmp     r10, 20005
    jg      .noprev
    lea     r11, [rel ls_dp]
    add     r10, 20005
    mov     edx, [r11 + r10*4]
    inc     edx
.noprev:
    lea     r11, [rel ls_dp]
    add     rax, 20005
    cmp     edx, [r11 + rax*4]
    jle     .store
    mov     [r11 + rax*4], edx
.store:
    cmp     edx, r8d
    jle     .n
    mov     r8d, edx
.n:
    inc     ecx
    jmp     .l
.d:
    mov     eax, r8d
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
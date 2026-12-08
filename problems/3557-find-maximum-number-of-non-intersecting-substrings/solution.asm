; LeetCode 3557. Find Maximum Number of Non-Intersecting Substrings
; int maxSubstrings(char *word)
; dp[i] = 前 i+1 个字符中最多能选出多少个互不相交的合法子串。
; 合法子串要求首尾字符相同且长度 >= 4。
; 转移：dp[i] = max(dp[i-1], 1 + best[word[i]])，
; 其中 best[c] 是在所有满足 j <= i-3 的位置 j（word[j] == c）上的
; max(dp[j-1])（j == 0 时取 0）。按 i 递增把 j = i-3 加入 best。
;
; System V AMD64 ABI: rdi = word, 返回值 eax

default rel

section .bss
align 4
ns_dp:
    resd 100005
ns_best:
    resd 26

section .text
global maxSubstrings
maxSubstrings:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; word
    xor     r13d, r13d
.len:
    cmp     byte [r12 + r13], 0
    je      .len_done
    inc     r13d
    jmp     .len
.len_done:
    test    r13d, r13d
    jz      .zero

    lea     r14, [rel ns_dp]
    lea     r15, [rel ns_best]

    xor     ecx, ecx
.init_best:
    mov     dword [r15 + rcx*4], -1
    inc     ecx
    cmp     ecx, 26
    jl      .init_best

    xor     ebx, ebx                ; i
    xor     eax, eax                ; dp[i-1]
.i_loop:
    cmp     ebx, r13d
    jge     .done

    ; 把 j = i - 3 加入 best（此时长度至少为 4）
    mov     edx, ebx
    sub     edx, 3
    js      .no_add
    movzx   ecx, byte [r12 + rdx]
    sub     ecx, 'a'
    xor     r8d, r8d
    test    edx, edx
    jz      .have_val
    mov     r8d, dword [r14 + rdx*4 - 4]
.have_val:
    cmp     r8d, dword [r15 + rcx*4]
    jle     .no_add
    mov     dword [r15 + rcx*4], r8d
.no_add:
    mov     r9d, eax                ; 不选当前字符
    movzx   ecx, byte [r12 + rbx]
    sub     ecx, 'a'
    mov     r8d, dword [r15 + rcx*4]
    test    r8d, r8d
    js      .store
    inc     r8d                     ; 选一个以 i 结尾的合法子串
    cmp     r8d, r9d
    jle     .store
    mov     r9d, r8d
.store:
    mov     dword [r14 + rbx*4], r9d
    mov     eax, r9d
    inc     ebx
    jmp     .i_loop

.done:
    mov     eax, dword [r14 + r13*4 - 4]
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

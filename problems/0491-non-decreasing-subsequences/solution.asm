; LeetCode 491. Non-decreasing Subsequences
; int **findSubsequences(int *nums, int n, int *returnSize, int **returnColumnSizes)
; DFS 枚举长度 >= 2 的非递减子序列，同一层用「值 -> 时间戳」数组去重。
;
; System V AMD64 ABI: rdi = nums, esi = n, rdx = returnSize, rcx = returnColumnSizes

default rel

section .text
global findSubsequences
findSubsequences:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     [rel nptr491], rdi
    mov     [rel n491], esi
    mov     [rel rs491], rdx
    mov     [rel rcs491], rcx
    mov     dword [rel cnt491], 0
    mov     dword [rel stamp491], 0
    lea     rdi, [rel used491]
    xor     eax, eax
    mov     ecx, 201
.zero:
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jnz     .zero
    xor     edi, edi
    xor     esi, esi
    call    dfs491
    mov     eax, [rel cnt491]
    mov     rdx, [rel rs491]
    mov     [rdx], eax
    mov     rdx, [rel rcs491]
    lea     rcx, [rel cols491]
    mov     [rdx], rcx
    lea     rax, [rel rows491]
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

dfs491:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r14d, edi
    mov     ebp, esi
    inc     dword [rel stamp491]
    mov     r15d, [rel stamp491]
    mov     ebx, r14d
.loop:
    mov     r12, [rel nptr491]
    cmp     ebx, [rel n491]
    jge     .done
    movsxd  rax, ebx
    mov     ecx, [r12 + rax*4]
    lea     rdx, [rel used491]
    movsxd  r8, ecx
    add     r8, 100
    cmp     [rdx + r8*4], r15d
    je      .next
    mov     [rdx + r8*4], r15d
    test    ebp, ebp
    jz      .ok
    lea     r9, [rel path491]
    movsxd  r10, ebp
    mov     eax, [r9 + r10*4 - 4]
    cmp     ecx, eax
    jl      .next
.ok:
    lea     r9, [rel path491]
    movsxd  r10, ebp
    mov     [r9 + r10*4], ecx
    inc     ebp
    cmp     ebp, 2
    jl      .norec
    mov     eax, [rel cnt491]
    movsxd  rsi, eax
    imul    rdx, rsi, 240
    lea     rdi, [rel flat491]
    add     rdi, rdx
    lea     rdx, [rel rows491]
    mov     [rdx + rsi*8], rdi
    lea     rdx, [rel cols491]
    mov     [rdx + rsi*4], ebp
    xor     ecx, ecx
.copy:
    cmp     ecx, ebp
    jge     .copyd
    lea     rax, [rel path491]
    movsxd  r10, ecx
    mov     r11d, [rax + r10*4]
    mov     [rdi + r10*4], r11d
    inc     ecx
    jmp     .copy
.copyd:
    inc     dword [rel cnt491]
.norec:
    mov     edi, ebx
    inc     edi
    mov     esi, ebp
    call    dfs491
    dec     ebp
.next:
    inc     ebx
    jmp     .loop
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
nptr491:  resq 1
n491:     resd 1
rs491:    resq 1
rcs491:   resq 1
cnt491:   resd 1
stamp491: resd 1
used491:  resd 201
path491:  resd 32
flat491:  resd 300000
rows491:  resq 32768
cols491:  resd 32768

section .note.GNU-stack noalloc noexec nowrite progbits

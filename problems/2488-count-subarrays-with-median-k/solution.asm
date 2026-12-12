; LeetCode 2488. Count Subarrays With Median K
; int countSubarrays(int* nums, int numsSize, int k)
;
; 把 >k 记 +1、<k 记 -1、k 记 0。含 k 的子数组中位数为 k 当且仅当区间和为 0。
; 以 k 的位置为中心，左右各做一次前缀和，用计数表配对。

section .bss
cntS: resd 200005

section .text
global countSubarrays
countSubarrays:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     rbx, rdi
    mov     r12d, esi               ; n
    mov     r13d, edx               ; k
    ; 清零计数表
    lea     rdi, [rel cntS]
    xor     ecx, ecx
.z:
    cmp     ecx, 200005
    jge     .zd
    mov     dword [rdi + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    ; 找 k 的下标
    xor     ecx, ecx
.f:
    cmp     ecx, r12d
    jge     .fd
    movsxd  rax, ecx
    cmp     [rbx + rax*4], r13d
    je      .fd
    inc     ecx
    jmp     .f
.fd:
    mov     r14d, ecx               ; pos
    ; 左侧前缀和（含 pos 本身，k 贡献 0）
    xor     r8d, r8d                ; 累计和
    mov     ecx, r14d
.l:
    cmp     ecx, 0
    jl      .ld
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    cmp     edx, r13d
    jl      .lm
    jg      .lp
    jmp     .lgo
.lm:
    dec     r8d
    jmp     .lgo
.lp:
    inc     r8d
.lgo:
    lea     rdi, [rel cntS]
    lea     eax, [r8d + 100002]
    movsxd  rax, eax
    inc     dword [rdi + rax*4]
    dec     ecx
    jmp     .l
.ld:
    ; 右侧前缀和并配对
    xor     r8d, r8d
    xor     eax, eax                ; ans
    mov     ecx, r14d
.r:
    cmp     ecx, r12d
    jge     .rd
    movsxd  r11, ecx
    mov     edx, [rbx + r11*4]
    cmp     edx, r13d
    jl      .rm
    jg      .rp
    jmp     .rgo
.rm:
    dec     r8d
    jmp     .rgo
.rp:
    inc     r8d
.rgo:
    ; 需要左侧和 == -r8 或 1-r8（偶数长度时中位取左中）
    lea     rdi, [rel cntS]
    mov     edx, 100002
    sub     edx, r8d
    movsxd  rdx, edx
    add     eax, [rdi + rdx*4]
    mov     edx, 100003
    sub     edx, r8d
    movsxd  rdx, edx
    add     eax, [rdi + rdx*4]
    inc     ecx
    jmp     .r
.rd:
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

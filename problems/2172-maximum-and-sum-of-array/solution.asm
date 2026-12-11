; LeetCode 2172. Maximum AND Sum of Array
; int maximumANDSum(int* nums, int numsSize, int numSlots)
;
; 每个槽位最多放 2 个数，三进制状态压缩 DP：
; 状态 s 的第 j 位三进制数字表示槽位 j+1 里放了几个数。

section .bss
dp2172: resd 19683
pw32172: resd 12
digs:   resd 12
s32:    resd 1
mx32:   resd 1

section .text
global maximumANDSum
maximumANDSum:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n
    mov     r13d, edx               ; k
    ; 3 的幂
    mov     ecx, 1
    xor     edx, edx
    lea     rsi, [rel pw32172]
.p3:
    cmp     edx, r13d
    jge     .p3d
    movsxd  rax, edx
    mov     [rsi + rax*4], ecx
    imul    ecx, 3
    inc     edx
    jmp     .p3
.p3d:
    mov     r14d, ecx               ; states = 3^k
    ; dp 置 -1
    lea     rdi, [rel dp2172]
    xor     edx, edx
.z:
    cmp     edx, r14d
    jge     .zd
    movsxd  rax, edx
    mov     dword [rdi + rax*4], -1
    inc     edx
    jmp     .z
.zd:
    mov     dword [rdi], 0
    mov     dword [rel s32], 0
.sl:
    mov     eax, [rel s32]
    cmp     eax, r14d
    jge     .sd
    lea     rdi, [rel dp2172]
    movsxd  rsi, eax
    mov     r15d, [rdi + rsi*4]     ; dp[s]
    test    r15d, r15d
    js      .nexts
    ; 拆三进制位
    mov     ecx, eax
    xor     r8d, r8d                ; 已放数量
    xor     r9d, r9d
    lea     r10, [rel digs]
.d1:
    cmp     r9d, r13d
    jge     .d1d
    mov     eax, ecx
    xor     edx, edx
    mov     r11d, 3
    div     r11d
    mov     ecx, eax
    movsxd  rax, r9d
    mov     [r10 + rax*4], edx
    add     r8d, edx
    inc     r9d
    jmp     .d1
.d1d:
    cmp     r8d, r12d
    jge     .nexts
    movsxd  rax, r8d
    mov     r11d, [rbx + rax*4]     ; v = nums[cnt]
    xor     r9d, r9d
.d2:
    cmp     r9d, r13d
    jge     .nexts
    lea     r10, [rel digs]
    movsxd  rax, r9d
    cmp     dword [r10 + rax*4], 2
    jge     .sk
    mov     ecx, r9d
    inc     ecx                     ; 槽位值 j+1
    and     ecx, r11d
    add     ecx, r15d               ; 候选值
    mov     eax, [rel s32]
    lea     rdx, [rel pw32172]
    movsxd  rsi, r9d
    add     eax, [rdx + rsi*4]      ; ns
    movsxd  rdx, eax
    lea     rsi, [rel dp2172]
    cmp     ecx, [rsi + rdx*4]
    jle     .sk
    mov     [rsi + rdx*4], ecx
.sk:
    inc     r9d
    jmp     .d2
.nexts:
    inc     dword [rel s32]
    jmp     .sl
.sd:
    ; 取位数和等于 n 的最大值
    mov     dword [rel mx32], 0
    xor     r8d, r8d                ; s
.fl:
    cmp     r8d, r14d
    jge     .fd
    mov     ecx, r8d
    xor     r9d, r9d                ; 位和
    xor     r10d, r10d
.fd1:
    cmp     r10d, r13d
    jge     .fd1d
    mov     eax, ecx
    xor     edx, edx
    mov     r11d, 3
    div     r11d
    mov     ecx, eax
    add     r9d, edx
    inc     r10d
    jmp     .fd1
.fd1d:
    cmp     r9d, r12d
    jne     .fnext
    lea     rdi, [rel dp2172]
    movsxd  rax, r8d
    mov     eax, [rdi + rax*4]
    cmp     eax, [rel mx32]
    jle     .fnext
    mov     [rel mx32], eax
.fnext:
    inc     r8d
    jmp     .fl
.fd:
    mov     eax, [rel mx32]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

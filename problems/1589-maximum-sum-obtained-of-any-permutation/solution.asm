; LeetCode 1589. Maximum Sum Obtained of Any Permutation
; int maxSumRangeQuery(int* nums, int numsSize, int** requests, int requestsSize, int* requestsColSize)
;
; 差分数组求每个位置被覆盖次数，次数与数值都降序配对，乘积求和取模。

section .bss
diff89: resd 100005

section .text
extern qsort
cmp89a:
    mov     eax, [rdi]
    mov     edx, [rsi]
    cmp     eax, edx
    jl      .lt
    jg      .gt
    xor     eax, eax
    ret
.lt:
    mov     eax, -1
    ret
.gt:
    mov     eax, 1
    ret
cmp89d:
    mov     eax, [rdi]
    mov     edx, [rsi]
    cmp     eax, edx
    jg      .gt
    jl      .lt
    xor     eax, eax
    ret
.gt:
    mov     eax, -1
    ret
.lt:
    mov     eax, 1
    ret

global maxSumRangeQuery
maxSumRangeQuery:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48
    mov     rbp, rsp

    mov     rbx, rdi                 ; nums
    mov     r12d, esi                ; n
    mov     r13, rdx                 ; requests
    mov     r14d, ecx                ; requestsSize
    lea     r15, [rel diff89]

    xor     ecx, ecx
    mov     eax, r12d
    inc     eax
.z:
    cmp     ecx, eax
    jge     .zd
    movsxd  rdx, ecx
    mov     dword [r15 + rdx*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     ecx, ecx
.rl:
    cmp     ecx, r14d
    jge     .rld
    movsxd  rax, ecx
    mov     rdx, [r13 + rax*8]
    mov     r8d, [rdx]
    mov     r9d, [rdx+4]
    movsxd  r8, r8d
    inc     dword [r15 + r8*4]
    mov     eax, r9d
    inc     eax
    movsxd  rax, eax
    dec     dword [r15 + rax*4]
    inc     ecx
    jmp     .rl
.rld:
    ; 前缀和变成覆盖次数
    mov     r8d, 0
    xor     ecx, ecx
.pf:
    cmp     ecx, r12d
    jge     .pfd
    movsxd  rax, ecx
    mov     eax, [r15 + rax*4]
    add     r8d, eax
    movsxd  rdx, ecx
    mov     [r15 + rdx*4], r8d
    inc     ecx
    jmp     .pf
.pfd:
    ; 排序：次数降序，nums 降序
    mov     rdi, r15
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp89d]
    call    qsort wrt ..plt
    mov     rdi, rbx
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp89d]
    call    qsort wrt ..plt

    xor     r8d, r8d                 ; 和（64 位）
    xor     r10d, r10d               ; 下标
    mov     r11d, 1000000007
.sm:
    cmp     r10d, r12d
    jge     .smd
    movsxd  rax, r10d
    mov     eax, [rbx + rax*4]
    movsxd  rax, eax
    movsxd  rdx, r10d
    mov     edx, [r15 + rdx*4]
    movsxd  rdx, edx
    imul    rax, rdx
    add     r8, rax
    mov     rax, r8
    xor     edx, edx
    div     r11
    mov     r8, rdx
    inc     r10d
    jmp     .sm
.smd:
    mov     eax, r8d
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

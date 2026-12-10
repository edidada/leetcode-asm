; LeetCode 930. Binary Subarrays With Sum
; int numSubarraysWithSum(int* nums, int numsSize, int goal)
;
; 前缀和计数：和为 goal 的子数组数 = Σ cnt[s] * cnt[s+goal]。

%define MAXN 100001

section .bss
align 4
cnt: resd MAXN

section .text
global numSubarraysWithSum
numSubarraysWithSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx

    lea     rdi, [rel cnt]
    xor     eax, eax
    mov     ecx, r12d
.z:
    test    ecx, ecx
    jz      .zd
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jmp     .z
.zd:
    lea     rdi, [rel cnt]
    mov     [rdi], eax         ; cnt[0] = 1（空前缀）
    mov     ecx, 1
    lea     rsi, [rel cnt]
    inc     dword [rsi]
    xor     edx, edx           ; 前缀和
    xor     r8d, r8d           ; 下标
.sum:
    cmp     r8d, r12d
    jge     .sumd
    movsxd  rax, r8d
    add     edx, [rbx + rax*4]
    movsxd  r9, edx
    inc     dword [rsi + r9*4]
    inc     r8d
    jmp     .sum
.sumd:
    xor     r14, r14           ; 答案
    test    r13d, r13d
    jnz     .pos
    ; goal == 0：同一前缀值成对，C(cnt,2)
    xor     r8d, r8d
.zloop:
    cmp     r8d, r12d
    jg      .done
    movsxd  rax, r8d
    mov     ecx, [rsi + rax*4]
    mov     edx, ecx
    dec     edx
    test    edx, edx
    js      .zn
    mov     eax, ecx
    imul    eax, edx
    cdq
    mov     ecx, 2
    idiv    ecx
    movsxd  rax, eax
    add     r14, rax
.zn:
    inc     r8d
    jmp     .zloop
.pos:
    xor     r8d, r8d           ; s
.loop:
    mov     eax, r8d
    add     eax, r13d
    cmp     eax, r12d
    jg      .done
    movsxd  rax, r8d
    mov     r9d, [rsi + rax*4]
    mov     eax, r8d
    add     eax, r13d
    movsxd  rax, eax
    mov     r10d, [rsi + rax*4]
    mov     eax, r9d
    imul    eax, r10d
    movsxd  rax, eax
    add     r14, rax
    inc     r8d
    jmp     .loop
.done:
    mov     rax, r14
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
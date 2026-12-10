; LeetCode 1498. Number of Subsequences That Satisfy the Given Sum Condition
; int numSubseq(int* nums, int numsSize, int target)
;
; 排序后双指针：最小值为 nums[i] 时，右端点 j 之前的任意子集都能配对，
; 贡献 2^(j-i)。指数取模 1e9+7 预先算好。

section .bss
pw98: resd 100005

section .text
extern qsort
cmp98:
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

global numSubseq
numSubseq:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx

    mov     rdi, rbx
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp98]
    call    qsort wrt ..plt

    lea     r14, [rel pw98]
    mov     dword [r14], 1
    mov     r15d, 1000000007
    mov     ecx, 1
.pw:
    cmp     ecx, r12d
    jge     .pwd
    mov     eax, ecx
    dec     eax
    movsxd  rax, eax
    mov     eax, [r14 + rax*4]
    add     eax, eax
    mov     edx, eax
    sub     edx, r15d
    cmp     eax, r15d
    jl      .pwk
    mov     eax, edx
.pwk:
    movsxd  rdx, ecx
    mov     [r14 + rdx*4], eax
    inc     ecx
    jmp     .pw
.pwd:
    xor     r8d, r8d                 ; lo
    mov     r9d, r12d
    dec     r9d                      ; hi
    xor     r10d, r10d               ; 答案
.tl:
    cmp     r8d, r9d
    jg      .tld
    movsxd  rax, r8d
    mov     eax, [rbx + rax*4]
    movsxd  rdx, r9d
    mov     edx, [rbx + rdx*4]
    add     eax, edx
    cmp     eax, r13d
    jg      .dec_hi
    mov     eax, r9d
    sub     eax, r8d
    movsxd  rax, eax
    mov     eax, [r14 + rax*4]
    add     r10d, eax
    mov     eax, r10d
    sub     eax, r15d
    cmp     r10d, r15d
    jl      .lo_ok
    mov     r10d, eax
.lo_ok:
    inc     r8d
    jmp     .tl
.dec_hi:
    dec     r9d
    jmp     .tl
.tld:
    mov     eax, r10d
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

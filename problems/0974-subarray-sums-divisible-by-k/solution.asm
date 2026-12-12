; LeetCode 974. Subarray Sums Divisible by K
; int subarraysDivByK(int* nums, int numsSize, int k)
;
; 前缀和对 k 取模（负数归一化），用 cnt[余数] 统计历史前缀个数；每个位置答案累加 cnt[余数]。

%define MAXK 10001

section .bss
align 4
cnt: resd MAXK

section .text
global subarraysDivByK
subarraysDivByK:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx          ; k

    lea     rdi, [rel cnt]
    xor     eax, eax
    mov     ecx, r13d
.z:
    test    ecx, ecx
    jz      .zd
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jmp     .z
.zd:
    lea     rdi, [rel cnt]
    mov     dword [rdi], 1     ; 空前缀余数 0

    xor     r14, r14           ; 答案
    xor     r15d, r15d         ; 前缀余数
    xor     r8d, r8d           ; 下标
.loop:
    cmp     r8d, r12d
    jge     .done
    movsxd  rax, r8d
    mov     edx, [rbx + rax*4]
    add     r15d, edx
    ; 归一化到 [0, k)
    mov     eax, r15d
    cdq
    idiv    r13d
    mov     r15d, edx
    test    r15d, r15d
    jns     .pos
    add     r15d, r13d
.pos:
    movsxd  rax, r15d
    mov     ecx, [rdi + rax*4]
    movsxd  rcx, ecx
    add     r14, rcx
    movsxd  rax, r15d
    inc     dword [rdi + rax*4]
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
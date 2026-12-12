; LeetCode 1679. Max Number of K-Sum Pairs
; int maxOperations(int* nums, int numsSize, int k)
;
; 排序后双指针配对，比较用 64 位避免溢出。

section .text
global maxOperations
maxOperations:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    movsxd  r13, edx                 ; k

    mov     ecx, 1
.ins:
    cmp     ecx, r12d
    jge     .insd
    movsxd  rax, ecx
    mov     r8d, [rbx + rax*4]
    mov     r9d, ecx
    dec     r9d
.sh:
    test    r9d, r9d
    js      .shd
    movsxd  rdx, r9d
    mov     eax, [rbx + rdx*4]
    cmp     eax, r8d
    jle     .shd
    mov     r10d, r9d
    inc     r10d
    movsxd  r10, r10d
    mov     [rbx + r10*4], eax
    dec     r9d
    jmp     .sh
.shd:
    mov     r10d, r9d
    inc     r10d
    movsxd  r10, r10d
    mov     [rbx + r10*4], r8d
    inc     ecx
    jmp     .ins
.insd:
    xor     r14d, r14d               ; 配对数
    xor     ecx, ecx                 ; 左指针
    mov     r15d, r12d
    dec     r15d                      ; 右指针
.tw:
    cmp     ecx, r15d
    jge     .twd
    movsxd  rax, ecx
    movsxd  r8, dword [rbx + rax*4]
    movsxd  rdx, r15d
    movsxd  r9, dword [rbx + rdx*4]
    mov     r10, r8
    add     r10, r9
    cmp     r10, r13
    jl      .inc_l
    jg      .dec_r
    inc     r14d
    inc     ecx
    dec     r15d
    jmp     .tw
.inc_l:
    inc     ecx
    jmp     .tw
.dec_r:
    dec     r15d
    jmp     .tw
.twd:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

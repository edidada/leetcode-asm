; LeetCode 1567. Maximum Length of Subarray With Positive Product
; int getMaxLen(int* nums, int numsSize)
;
; 记录以当前位置结尾、乘积为正/负的最长长度。

section .text
global getMaxLen
getMaxLen:
    push    rbx
    push    r12
    mov     rbx, rdi
    mov     r12d, esi
    xor     r8d, r8d                 ; 正长度
    xor     r9d, r9d                 ; 负长度
    xor     r10d, r10d               ; 答案
    xor     ecx, ecx
.l:
    cmp     ecx, r12d
    jge     .dn
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    test    edx, edx
    jz      .zero
    js      .neg
    ; 正数
    inc     r8d
    test    r9d, r9d
    jz      .posn
    inc     r9d
.posn:
    jmp     .upd
.neg:
    ; 负数：交换角色
    mov     eax, r8d
    test    r9d, r9d
    jz      .negn
    lea     r8d, [r9d + 1]
    jmp     .negn2
.negn:
    xor     r8d, r8d
.negn2:
    inc     eax
    mov     r9d, eax                 ; 新负长度 = 旧正长度 + 1
    jmp     .upd
.zero:
    xor     r8d, r8d
    xor     r9d, r9d
.upd:
    cmp     r8d, r10d
    jle     .nx
    mov     r10d, r8d
.nx:
    inc     ecx
    jmp     .l
.dn:
    mov     eax, r10d
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

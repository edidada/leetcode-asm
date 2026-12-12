; LeetCode 945. Minimum Increment to Make Array Unique
; int minIncrementForUnique(int* nums, int numsSize)
;
; 计数排序后在值域上贪心：每个值依次被抬到 max(值, 上一个已用值+1)。

%define MAXV 100000

section .bss
align 4
cnt: resd MAXV + 1

section .text
global minIncrementForUnique
minIncrementForUnique:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi

    lea     rdi, [rel cnt]
    xor     eax, eax
    mov     ecx, MAXV + 1
.z:
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jnz     .z

    lea     rdi, [rel cnt]
    xor     ecx, ecx
.in:
    cmp     ecx, r12d
    jge     .ind
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    movsxd  rdx, edx
    inc     dword [rdi + rdx*4]
    inc     ecx
    jmp     .in
.ind:
    xor     r14, r14           ; 答案
    mov     r15d, -1           ; 上一个已用值
    xor     r8d, r8d           ; 当前值 v
.val:
    cmp     r8d, MAXV
    jg      .vald
    movsxd  rax, r8d
    mov     r9d, [rdi + rax*4]
    test    r9d, r9d
    jz      .vnext
.copies:
    test    r9d, r9d
    jz      .vnext
    mov     eax, r15d
    inc     eax
    cmp     eax, r8d
    jge     .use
    mov     eax, r8d
.use:
    mov     r15d, eax          ; 本次占用的值
    mov     edx, eax
    sub     edx, r8d           ; 增量
    movsxd  rdx, edx
    add     r14, rdx
    dec     r9d
    jmp     .copies
.vnext:
    inc     r8d
    jmp     .val
.vald:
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
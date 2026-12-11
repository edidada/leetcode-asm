; LeetCode 2654. Minimum Number of Operations to Make All Array Elements Equal to 1
; int minOperations(int* nums, int numsSize)
;
; 有 1 时，其余元素各需一次操作。没有 1 时，先找到最短的 gcd 为 1 的连续子数组，
; 用它造出一个 1（长度-1 次操作），再把这个 1 扩散到其它位置。

section .text
global minOperations
minOperations:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     rbx, rdi
    mov     r12d, esi               ; n
    xor     r13d, r13d              ; 1 的个数
    xor     ecx, ecx
.c1:
    cmp     ecx, r12d
    jge     .c1d
    movsxd  rax, ecx
    cmp     dword [rbx + rax*4], 1
    jne     .sk1
    inc     r13d
.sk1:
    inc     ecx
    jmp     .c1
.c1d:
    test    r13d, r13d
    jz      .nosone
    mov     eax, r12d
    sub     eax, r13d
    jmp     .ret
.nosone:
    mov     r14d, r12d              ; 最短长度，初始 n+1 语义
    inc     r14d
    xor     r8d, r8d                ; i
.oi:
    cmp     r8d, r12d
    jge     .oid
    movsxd  rax, r8d
    mov     r9d, [rbx + rax*4]      ; g
    mov     r10d, r8d
    inc     r10d                    ; j
.oj:
    cmp     r10d, r12d
    jge     .ojd
    ; g = gcd(g, nums[j])
    mov     eax, r9d
    movsxd  rdx, r10d
    mov     ecx, [rbx + rdx*4]
.gg:
    test    ecx, ecx
    jz      .ggd
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .gg
.ggd:
    mov     r9d, eax
    cmp     r9d, 1
    jne     .ojn
    ; 找到 gcd 1 的窗口
    mov     eax, r10d
    sub     eax, r8d
    inc     eax                     ; 长度
    cmp     eax, r14d
    jge     .ojd
    mov     r14d, eax
    jmp     .ojd
.ojn:
    inc     r10d
    jmp     .oj
.ojd:
    inc     r8d
    jmp     .oi
.oid:
    cmp     r14d, r12d
    jle     .oklen
    mov     eax, -1
    jmp     .ret
.oklen:
    mov     eax, r14d
    dec     eax                     ; 造一个 1
    add     eax, r12d
    dec     eax                     ; 再扩散到其余 n-1 个
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 1536. Minimum Swaps to Arrange a Binary Grid
; int minSwaps(int** grid, int gridSize, int* gridColSize)
;
; 统计每行末尾连续 0 的个数，从上到下贪心把最近的合格行冒泡上来。

section .bss
tz36: resd 205

section .text
global minSwaps
minSwaps:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, [rdx]
    lea     r14, [rel tz36]
    xor     ecx, ecx
.r:
    cmp     ecx, r12d
    jge     .rd
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    xor     r8d, r8d                 ; 末尾 0 个数
    mov     r9d, r13d
    dec     r9d
.z:
    test    r9d, r9d
    js      .zd
    movsxd  rax, r9d
    cmp     dword [rdx + rax*4], 0
    jne     .zd
    inc     r8d
    dec     r9d
    jmp     .z
.zd:
    movsxd  rax, ecx
    mov     [r14 + rax*4], r8d
    inc     ecx
    jmp     .r
.rd:
    xor     r15d, r15d               ; 交换次数
    xor     ecx, ecx                 ; 目标行
.li:
    cmp     ecx, r12d
    jge     .lid
    mov     eax, r12d
    dec     eax
    sub     eax, ecx                 ; 需要的最少末尾 0
    mov     r8d, ecx
.f:
    cmp     r8d, r12d
    jge     .fail
    movsxd  rdx, r8d
    mov     edx, [r14 + rdx*4]
    cmp     edx, eax
    jge     .fnd
    inc     r8d
    jmp     .f
.fnd:
    mov     eax, r8d
    sub     eax, ecx                 ; 需要上移的距离
    add     r15d, eax
.mv:
    cmp     r8d, ecx
    jle     .mn
    movsxd  rax, r8d
    mov     r9d, [r14 + rax*4]       ; tz[j]
    mov     edx, r8d
    dec     edx
    movsxd  rdx, edx
    mov     r10d, [r14 + rdx*4]      ; tz[j-1]
    mov     [r14 + rax*4], r10d
    mov     [r14 + rdx*4], r9d
    dec     r8d
    jmp     .mv
.mn:
    inc     ecx
    jmp     .li
.fail:
    mov     eax, -1
    jmp     .ret
.lid:
    mov     eax, r15d
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

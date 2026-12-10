; LeetCode 1033. Moving Stones Until Consecutive
; int* numMovesStones(int a, int b, int c, int* returnSize)
;
; 排序成 x<y<z。最小步数：三颗已连续为 0；任一间隔 ≤ 2 可一步到位，否则 2。
; 最大步数：z-x-2（每次只挪一颗到相邻空位）。

extern malloc

section .text
global numMovesStones
numMovesStones:
    push    rbx
    push    r12
    sub     rsp, 8

    mov     [rsp], rcx
    mov     r8d, edi
    mov     r9d, esi
    mov     r10d, edx
    cmp     r8d, r9d
    jle     .s1
    xchg    r8d, r9d
.s1:
    cmp     r9d, r10d
    jle     .s2
    xchg    r9d, r10d
.s2:
    cmp     r8d, r9d
    jle     .s3
    xchg    r8d, r9d
.s3:
    mov     eax, r9d
    sub     eax, r8d
    mov     edx, r10d
    sub     edx, r9d

    cmp     eax, 1
    jne     .nz
    cmp     edx, 1
    jne     .nz
    xor     ebx, ebx
    xor     r12d, r12d
    jmp     .alloc
.nz:
    mov     ebx, 2
    cmp     eax, 2
    jle     .one
    cmp     edx, 2
    jg      .mx
.one:
    mov     ebx, 1
.mx:
    mov     r12d, r10d
    sub     r12d, r8d
    sub     r12d, 2
.alloc:
    mov     edi, 8
    call    malloc wrt ..plt
    mov     [rax], ebx
    mov     [rax + 4], r12d
    mov     rcx, [rsp]
    mov     dword [rcx], 2
    add     rsp, 8
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
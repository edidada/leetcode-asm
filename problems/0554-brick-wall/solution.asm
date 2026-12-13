; LeetCode 554. Brick Wall
; int leastBricks(int **wall, int wallSize, int *wallColSize)
;
; 统计每行除末尾砖外的前缀和，出现最多的缝隙位置就是最优切点。

default rel

section .bss
align 8
sums554: resd 20000
n554:    resd 1

section .text
extern qsort

global leastBricks
leastBricks:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     dword [n554], 0
    xor     r15d, r15d
.row:
    cmp     r15d, r13d
    jge     .sort
    mov     rax, r15
    mov     rbx, [r12 + rax*8]
    mov     ecx, [r14 + rax*4]
    dec     ecx
    xor     r8d, r8d
    xor     r9d, r9d
.col:
    cmp     r9d, ecx
    jge     .rowdone
    add     r8d, [rbx + r9*4]
    mov     eax, [n554]
    mov     [sums554 + rax*4], r8d
    inc     eax
    mov     [n554], eax
    inc     r9d
    jmp     .col
.rowdone:
    inc     r15d
    jmp     .row
.sort:
    lea     rdi, [sums554]
    mov     esi, [n554]
    mov     edx, 4
    lea     rcx, [p554_cmp]
    call    qsort wrt ..plt
    ; 最长等值段
    mov     edx, [n554]
    test    edx, edx
    jz      .zero
    mov     r8d, 1
    mov     r9d, 0
    mov     r10d, 1
    mov     ecx, 1
.cnt:
    cmp     ecx, edx
    jge     .cntd
    mov     eax, [sums554 + rcx*4]
    cmp     eax, [sums554 + rcx*4 - 4]
    jne     .reset
    inc     r10d
    jmp     .next2
.reset:
    mov     r10d, 1
.next2:
    cmp     r10d, r8d
    jle     .nx
    mov     r8d, r10d
.nx:
    inc     ecx
    jmp     .cnt
.cntd:
    mov     eax, r13d
    sub     eax, r8d
    jmp     .out
.zero:
    mov     eax, r13d
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

p554_cmp:
    mov     eax, [rdi]
    mov     edx, [rsi]
    xor     ecx, ecx
    cmp     eax, edx
    jle     .le
    mov     ecx, 1
    jmp     .done
.le:
    jge     .done
    mov     ecx, -1
.done:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
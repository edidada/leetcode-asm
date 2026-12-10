; LeetCode 807. Max Increase to Keep City Skyline
; int maxIncreaseFixing(int** grid, int gridSize, int* gridColSize)
;
; 每格上限 = min(本行最大值, 本列最大值)，累加差值。

%define MAXN 128

section .bss
align 4
rmax: resd MAXN
cmax: resd MAXN

section .text
global maxIncreaseFixing
maxIncreaseFixing:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     r12d, esi          ; 行数
    mov     r13d, [rdx]        ; 列数

    lea     rbx, [rel rmax]
    xor     eax, eax
    mov     ecx, MAXN*2
.clr:
    mov     dword [rbx], 0
    add     rbx, 4
    dec     ecx
    jnz     .clr

    xor     r14d, r14d         ; 行
.scan_row:
    cmp     r14d, r12d
    jge     .scan_done
    movsxd  rax, r14d
    mov     rsi, [rdi + rax*8]
    lea     rbx, [rel rmax]
    lea     r8, [rel cmax]
    xor     ecx, ecx
.scan_col:
    cmp     ecx, r13d
    jge     .next_row
    movsxd  rax, ecx
    mov     r9d, [rsi + rax*4]
    cmp     r9d, [rbx + r14*4]
    jle     .m1
    mov     [rbx + r14*4], r9d
.m1:
    cmp     r9d, [r8 + rax*4]
    jle     .m2
    mov     [r8 + rax*4], r9d
.m2:
    inc     ecx
    jmp     .scan_col
.next_row:
    inc     r14d
    jmp     .scan_row
.scan_done:

    xor     r9d, r9d           ; 总和
    xor     r14d, r14d
.sum_row:
    cmp     r14d, r12d
    jge     .done
    movsxd  rax, r14d
    mov     rsi, [rdi + rax*8]
    lea     rbx, [rel rmax]
    lea     r8, [rel cmax]
    xor     ecx, ecx
.sum_col:
    cmp     ecx, r13d
    jge     .next_sum
    movsxd  rax, ecx
    mov     r10d, [rbx + r14*4]
    cmp     r10d, [r8 + rax*4]
    jle     .lim
    mov     r10d, [r8 + rax*4]
.lim:
    sub     r10d, [rsi + rax*4]
    add     r9d, r10d
    inc     ecx
    jmp     .sum_col
.next_sum:
    inc     r14d
    jmp     .sum_row
.done:
    mov     eax, r9d
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 1094. Car Pooling
; int carPooling(int** trips, int tripsSize, int* tripsColSize, int capacity)
;
; 位置只有 0..1000，用差分数组：每个行程在 from 处 +num，在 to 处 -num；
; 最后前缀和扫一遍，任何位置人数超过 capacity 就返回 0。

section .bss
align 4
cp_diff: resd 1005

section .text
global carPooling
global carPooling
carPooling:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, ecx

    lea     rdi, [rel cp_diff]
    xor     eax, eax
    mov     ecx, 1002
    rep stosd

    lea     r14, [rel cp_diff]
    xor     ecx, ecx
.b:
    cmp     ecx, r12d
    jge     .bd
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    mov     eax, [rdx]
    mov     r8d, [rdx + 4]
    mov     r9d, [rdx + 8]
    movsxd  r8, r8d
    add     [r14 + r8*4], eax
    movsxd  r9, r9d
    sub     [r14 + r9*4], eax
    inc     ecx
    jmp     .b
.bd:
    xor     ebp, ebp
    xor     ecx, ecx
.s:
    cmp     ecx, 1001
    jge     .ok
    movsxd  rax, ecx
    add     ebp, [r14 + rax*4]
    cmp     ebp, r13d
    jg      .no
    inc     ecx
    jmp     .s
.ok:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
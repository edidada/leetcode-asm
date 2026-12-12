; LeetCode 3937. Minimum Operations to Make Array Modulo Alternating I
; int minOperations(int *nums, int numsSize, int k)
; 对每个目标余数 t 预先算好「偶数下标 / 奇数下标」的总调整代价，
; 再枚举 x != y 取最小代价和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 8
mo_even:    resd 1005
mo_odd:     resd 1005

section .text
global minOperations
minOperations:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    lea     rbx, [rel mo_even]
    lea     r15, [rel mo_odd]
    xor     ecx, ecx
.clear:
    cmp     ecx, r14d
    jge     .start
    movsxd  rax, ecx
    mov     dword [rbx + rax*4], 0
    mov     dword [r15 + rax*4], 0
    inc     ecx
    jmp     .clear
.start:
    xor     ecx, ecx
.each:
    cmp     ecx, r13d
    jge     .pick
    mov     eax, [r12 + rcx*4]
    xor     edx, edx
    div     r14d                    ; edx = 余数
    mov     r8d, edx
    xor     r9d, r9d                ; 目标余数 t
.inner:
    cmp     r9d, r14d
    jge     .nexti
    mov     r10d, r9d
    sub     r10d, r8d               ; t - r
    jns     .pos
    add     r10d, r14d
.pos:
    mov     r11d, r14d
    sub     r11d, r10d              ; k - d
    cmp     r11d, r10d
    jge     .use
    mov     r10d, r11d
.use:
    test    ecx, 1
    jnz     .odd
    movsxd  rax, r9d
    add     [rbx + rax*4], r10d
    jmp     .bump
.odd:
    movsxd  rax, r9d
    add     [r15 + rax*4], r10d
.bump:
    inc     r9d
    jmp     .inner
.nexti:
    inc     ecx
    jmp     .each
.pick:
    mov     r8d, 0x7fffffff         ; 最优代价
    xor     ecx, ecx                 ; x
.outer:
    cmp     ecx, r14d
    jge     .done
    xor     r9d, r9d                 ; y
.innerc:
    cmp     r9d, r14d
    jge     .nextx
    cmp     r9d, ecx
    je      .skipy
    movsxd  rax, ecx
    mov     r10d, [rbx + rax*4]
    movsxd  rax, r9d
    add     r10d, [r15 + rax*4]
    cmp     r10d, r8d
    jge     .skipy
    mov     r8d, r10d
.skipy:
    inc     r9d
    jmp     .innerc
.nextx:
    inc     ecx
    jmp     .outer
.done:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
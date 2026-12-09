; LeetCode 2418. Sort the People
; char **sortPeople(char **names, int namesSize, int *heights, int heightsSize, int *returnSize)
; 按身高降序把名字指针搬进结果数组。
;
; System V AMD64 ABI: rdi = names, esi = n, rdx = heights, ecx = heightsSize, r8 = returnSize

default rel

section .bss
align 8
sp_idx:     resd 1005
sp_out:     resq 1005

section .text
global sortPeople
sortPeople:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; names
    mov     r13d, esi               ; n
    mov     r14, rdx                ; heights
    mov     r15, r8                 ; returnSize
    lea     rbx, [rel sp_idx]

    xor     ecx, ecx
.initidx:
    cmp     ecx, r13d
    jge     .sortinit
    movsxd  rax, ecx
    mov     [rbx + rax*4], ecx
    inc     ecx
    jmp     .initidx

.sortinit:
    mov     ecx, 1
.outer:
    cmp     ecx, r13d
    jge     .build
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]      ; key 下标
    movsxd  r8, edx
    mov     r9d, [r14 + r8*4]       ; key 身高
    mov     r10d, ecx
.shift:
    test    r10d, r10d
    jz      .place
    mov     eax, r10d
    dec     eax
    movsxd  rax, eax
    mov     r11d, [rbx + rax*4]     ; 前面的下标
    movsxd  r8, r11d
    mov     r8d, [r14 + r8*4]       ; 前面的身高
    cmp     r8d, r9d
    jge     .place
    movsxd  rax, r10d
    mov     [rbx + rax*4], r11d
    dec     r10d
    jmp     .shift
.place:
    movsxd  rax, r10d
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .outer

.build:
    lea     r9, [rel sp_out]
    xor     ecx, ecx
.bloop:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    movsxd  rdx, edx
    mov     r10, [r12 + rdx*8]
    mov     [r9 + rax*8], r10
    inc     ecx
    jmp     .bloop
.done:
    mov     [r15], r13d
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
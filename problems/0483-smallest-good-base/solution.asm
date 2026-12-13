; LeetCode 483. Smallest Good Base
; char *smallestGoodBase(char *n)
;
; 枚举位数 m，二分基数 k，用 64 位乘加并带溢出判定。

default rel

section .text
extern malloc

global smallestGoodBase
smallestGoodBase:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    ; 解析 n
    xor     eax, eax
    xor     r15d, r15d
    mov     rbx, 0
.pl:
    movzx   eax, byte [rdi + rbx]
    test    al, al
    jz      .pd
    sub     eax, '0'
    mov     rdx, 10
    imul    r15, rdx
    add     r15, rax
    inc     rbx
    jmp     .pl
.pd:
    mov     r14, r15              ; n

    mov     r12d, 63
.ml:
    cmp     r12d, 3
    jl      .two
    mov     r13, 2                ; lo
    mov     rbx, r14
    dec     rbx                   ; hi
.bl:
    cmp     r13, rbx
    jg      .mn
    mov     rcx, r13
    add     rcx, rbx
    shr     rcx, 1                ; mid
    mov     rdi, rcx
    mov     esi, r12d
    mov     rdx, r14
    mov     [rsp + 0], rcx
    call    p483_good
    cmp     eax, 0
    jl      .less
    jg      .greater
    mov     rdx, [rsp + 0]
    jmp     .found
.less:
    mov     r13, [rsp + 0]
    inc     r13
    jmp     .bl
.greater:
    mov     rbx, [rsp + 0]
    dec     rbx
    jmp     .bl
.mn:
    dec     r12d
    jmp     .ml
.two:
    mov     rdx, r14
    dec     rdx
.found:
    mov     [rsp + 8], rdx
    mov     edi, 24
    call    malloc wrt ..plt
    mov     rdi, rax
    mov     rbx, [rsp + 8]
    ; 十进制写入（反向）
    xor     ecx, ecx
.dg:
    mov     rax, rbx
    mov     r8, 10
    xor     edx, edx
    div     r8
    add     dl, '0'
    mov     [rsp + 16 + rcx], dl
    inc     ecx
    mov     rbx, rax
    test    rbx, rbx
    jnz     .dg
    ; 反转
    xor     r9d, r9d
.rv:
    cmp     r9d, ecx
    jge     .rvd
    mov     eax, ecx
    dec     eax
    sub     eax, r9d
    mov     dl, [rsp + 16 + rax]
    mov     [rdi + r9], dl
    inc     r9d
    jmp     .rv
.rvd:
    mov     byte [rdi + rcx], 0
    mov     rax, rdi

    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

; rdi=k, esi=m, rdx=n -> -1 / 0 / 1
p483_good:
    mov     r8, rdx
    mov     rax, 1
    mov     ecx, 0
.l:
    inc     ecx
    cmp     ecx, esi
    jge     .done
    mul     rdi
    test    rdx, rdx
    jnz     .gt
    add     rax, 1
    jc      .gt
    cmp     rax, r8
    ja      .gt
    jmp     .l
.done:
    cmp     rax, r8
    jb      .lt
    ja      .gt
    xor     eax, eax
    ret
.lt:
    mov     eax, -1
    ret
.gt:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
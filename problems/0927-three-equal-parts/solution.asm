; LeetCode 927. Three Equal Parts
; int* threeEqualParts(int* arr, int arrSize, int* returnSize)
;
; 1 的总数必须是 3 的倍数；把 1 分成三份，每份从自己的第一个 1 开始逐位比对，
; 结尾的 0 属于最后一段。

section .bss
align 4
res: resd 2

section .text
global threeEqualParts
threeEqualParts:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx           ; returnSize

    xor     r14d, r14d         ; 1 的总数
    xor     ecx, ecx
.cnt:
    cmp     ecx, r12d
    jge     .cntd
    movsxd  rax, ecx
    cmp     dword [rbx + rax*4], 1
    jne     .n
    inc     r14d
.n:
    inc     ecx
    jmp     .cnt
.cntd:
    lea     rdi, [rel res]
    test    r14d, r14d
    jnz     .nonzero
    mov     dword [rdi], 0
    mov     eax, r12d
    dec     eax
    mov     [rdi + 4], eax
    mov     dword [r13], 2
    mov     rax, rdi
    jmp     .ret

.nonzero:
    mov     eax, r14d
    mov     ecx, 3
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .bad
    mov     ebp, eax           ; 每份 1 的个数
    ; 找三个起点
    xor     ecx, ecx           ; 已见 1 数
    mov     r8d, -1            ; p0
    mov     r9d, -1            ; p1
    mov     r10d, -1           ; p2
    xor     edx, edx           ; 下标
.find:
    cmp     edx, r12d
    jge     .findd
    movsxd  rax, edx
    cmp     dword [rbx + rax*4], 1
    jne     .fnext
    test    r8d, r8d
    jns     .p1
    mov     r8d, edx
    jmp     .fnext
.p1:
    cmp     ecx, ebp
    jne     .p2
    test    r9d, r9d
    jns     .p2
    mov     r9d, edx
    jmp     .fnext
.p2:
    mov     eax, ebp
    add     eax, ebp
    cmp     ecx, eax
    jne     .fnext
    test    r10d, r10d
    jns     .fnext
    mov     r10d, edx
.fnext:
    movsxd  rax, edx
    cmp     dword [rbx + rax*4], 1
    jne     .finc
    inc     ecx
.finc:
    inc     edx
    jmp     .find
.findd:
    ; 段长 = n - p2
    mov     r14d, r12d
    sub     r14d, r10d
    ; p1 + len <= p2 必须成立
    mov     eax, r9d
    add     eax, r14d
    cmp     eax, r10d
    jg      .bad
    ; 逐位比较
    xor     ecx, ecx
.v1:
    cmp     ecx, r14d
    jge     .v2start
    movsxd  rax, ecx
    mov     edx, r8d
    add     edx, ecx
    movsxd  rdx, edx
    mov     r11d, [rbx + rdx*4]
    mov     edx, r9d
    add     edx, ecx
    movsxd  rdx, edx
    cmp     r11d, [rbx + rdx*4]
    jne     .bad
    inc     ecx
    jmp     .v1
.v2start:
    xor     ecx, ecx
.v2:
    cmp     ecx, r14d
    jge     .ok
    movsxd  rax, ecx
    mov     edx, r9d
    add     edx, ecx
    movsxd  rdx, edx
    mov     r11d, [rbx + rdx*4]
    mov     edx, r10d
    add     edx, ecx
    movsxd  rdx, edx
    cmp     r11d, [rbx + rdx*4]
    jne     .bad
    inc     ecx
    jmp     .v2
.ok:
    lea     rdi, [rel res]
    mov     eax, r8d
    add     eax, r14d
    dec     eax
    mov     [rdi], eax
    mov     eax, r9d
    add     eax, r14d
    mov     [rdi + 4], eax
    mov     dword [r13], 2
    mov     rax, rdi
    jmp     .ret
.bad:
    lea     rdi, [rel res]
    mov     dword [rdi], -1
    mov     dword [rdi + 4], -1
    mov     dword [r13], 2
    mov     rax, rdi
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
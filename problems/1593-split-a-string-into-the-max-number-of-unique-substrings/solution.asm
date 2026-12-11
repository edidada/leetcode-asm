; LeetCode 1593. Split a String Into the Max Number of Unique Substrings
; int maxUniqueSplit(char* s)
;
; 回溯：枚举切点，用列表记录已经用过的子串（比较长度 + 逐字符）。

section .bss
st93:  resd 20
en93:  resd 20
cnt93: resd 1
ptr93: resq 1
len93: resd 1

section .text
global maxUniqueSplit
maxUniqueSplit:
    push    rbx
    mov     [rel ptr93], rdi
    xor     ecx, ecx
.l:
    movsxd  rax, ecx
    cmp     byte [rdi + rax], 0
    je      .d
    inc     ecx
    jmp     .l
.d:
    mov     [rel len93], ecx
    mov     dword [rel cnt93], 0
    xor     edi, edi
    call    best93
    pop     rbx
    ret

; edi = 起点 -> eax = 最多还能切出的段数
best93:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16
    mov     r12d, edi
    mov     eax, [rel len93]
    cmp     r12d, eax
    jl      .go
    xor     eax, eax
    jmp     .ret
.go:
    mov     dword [rsp], -1          ; 最优
    mov     r13d, r12d
    inc     r13d                     ; 结束位置
.el:
    mov     eax, [rel len93]
    cmp     r13d, eax
    jg      .eld
    ; 检查 [r12, r13) 是否用过
    mov     rbx, [rel ptr93]
    mov     r14d, [rel cnt93]
    xor     r15d, r15d
.chk:
    cmp     r15d, r14d
    jge     .ok
    ; 长度比较
    lea     rbp, [rel st93]
    lea     r9, [rel en93]
    movsxd  rax, r15d
    mov     ecx, [r9 + rax*4]
    mov     edx, [rbp + rax*4]
    sub     ecx, edx                 ; 旧长度
    mov     eax, r13d
    sub     eax, r12d                ; 新长度
    cmp     ecx, eax
    jne     .next
    ; 逐字符比较
    xor     esi, esi
.cmp:
    cmp     esi, ecx
    jge     .used
    lea     rbp, [rel st93]
    movsxd  rax, r15d
    mov     edx, [rbp + rax*4]
    add     edx, esi
    movsxd  rdx, edx
    movzx   r8d, byte [rbx + rdx]
    mov     eax, r12d
    add     eax, esi
    cdqe
    movzx   r9d, byte [rbx + rax]
    cmp     r8d, r9d
    jne     .next
    inc     esi
    jmp     .cmp
.used:
    jmp     .eb
.next:
    inc     r15d
    jmp     .chk
.ok:
    ; 加入并递归
    lea     rbp, [rel st93]
    lea     r9, [rel en93]
    movsxd  rax, r14d
    mov     [rbp + rax*4], r12d
    mov     [r9 + rax*4], r13d
    inc     dword [rel cnt93]
    mov     edi, r13d
    call    best93
    dec     dword [rel cnt93]
    inc     eax
    cmp     eax, [rsp]
    jle     .eb
    mov     [rsp], eax
.eb:
    inc     r13d
    jmp     .el
.eld:
    mov     eax, [rsp]
.ret:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 1424. Diagonal Traverse II
; int* findDiagonalOrder(int** nums, int numsSize, int* numsColSize, int* returnSize)
;
; 按 i+j 从小到大、同一对角线上 i 从大到小遍历，越界列跳过。

section .bss
dgout:  resd 100005

section .text
global findDiagonalOrder
findDiagonalOrder:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx
    mov     rbp, rcx                 ; returnSize

    xor     r14d, r14d               ; maxcol
    xor     ecx, ecx
.mc:
    cmp     ecx, r12d
    jge     .mcd
    movsxd  rax, ecx
    mov     eax, [r13 + rax*4]
    cmp     eax, r14d
    jle     .mcn
    mov     r14d, eax
.mcn:
    inc     ecx
    jmp     .mc
.mcd:
    lea     r15, [rel dgout]
    xor     r9d, r9d                 ; 输出计数
    mov     r10d, r12d
    add     r10d, r14d
    dec     r10d                     ; 对角线条数
    xor     r11d, r11d               ; d
.dl:
    cmp     r11d, r10d
    jge     .dn
    mov     ecx, r11d                ; i 上界
    mov     eax, r12d
    dec     eax
    cmp     ecx, eax
    jle     .iok
    mov     ecx, eax
.iok:
    mov     edx, r11d                ; i 下界
    sub     edx, r14d
    inc     edx
    test    edx, edx
    jns     .lok
    xor     edx, edx
.lok:
.il:
    cmp     ecx, edx
    jl      .dnext
    mov     esi, r11d
    sub     esi, ecx                 ; j = d - i
    movsxd  rax, ecx
    mov     eax, [r13 + rax*4]
    cmp     esi, eax
    jge     .inext
    movsxd  rax, ecx
    mov     rdi, [rbx + rax*8]
    movsxd  rax, esi
    mov     eax, [rdi + rax*4]
    movsxd  rdi, r9d
    mov     [r15 + rdi*4], eax
    inc     r9d
.inext:
    dec     ecx
    jmp     .il
.dnext:
    inc     r11d
    jmp     .dl
.dn:
    mov     [rbp], r9d
    lea     rax, [rel dgout]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

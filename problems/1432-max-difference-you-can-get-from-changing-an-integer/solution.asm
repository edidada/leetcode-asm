; LeetCode 1432. Max Difference You Can Get From Changing an Integer
; int maxDiff(int num)
;
; 先把数字拆成十进制各位，再分别做一次"同数字全替换"得到最大值与最小值。

section .bss
dig32: resd 16

section .text
global maxDiff
maxDiff:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    lea     rbx, [rel dig32]
    mov     eax, edi
    xor     ecx, ecx
.ext:
    test    eax, eax
    jz      .extd
    xor     edx, edx
    mov     esi, 10
    div     esi
    movsxd  rdi, ecx
    mov     [rbx + rdi*4], edx
    inc     ecx
    jmp     .ext
.extd:
    mov     r12d, ecx                ; 位数

    ; 最大值：从最高位找第一个不是 9 的数字
    mov     r13d, -1
    mov     ecx, r12d
    dec     ecx
.mxd:
    test    ecx, ecx
    js      .mxdd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    cmp     eax, 9
    je      .mxdn
    mov     r13d, eax
    jmp     .mxdd
.mxdn:
    dec     ecx
    jmp     .mxd
.mxdd:
    xor     r14d, r14d               ; 最大值
    mov     r15d, 1
    xor     ecx, ecx
.mvl:
    cmp     ecx, r12d
    jge     .mvld
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    cmp     eax, r13d
    jne     .mvk
    mov     eax, 9
.mvk:
    imul    eax, r15d
    add     r14d, eax
    imul    r15d, r15d, 10
    inc     ecx
    jmp     .mvl
.mvld:
    ; 最小值：最高位不是 1 就替换成 1；否则把最高位之后第一个非 0/非 1 的数字替换成 0
    mov     ecx, r12d
    dec     ecx
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    mov     r13d, -1
    mov     r9d, 0
    cmp     eax, 1
    je      .find2
    mov     r13d, eax
    mov     r9d, 1
    jmp     .mnd
.find2:
    dec     ecx
.f2l:
    test    ecx, ecx
    js      .mnd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    test    eax, eax
    jz      .f2n
    cmp     eax, 1
    je      .f2n
    mov     r13d, eax
    jmp     .mnd
.f2n:
    dec     ecx
    jmp     .f2l
.mnd:
    xor     r8d, r8d                 ; 最小值
    mov     r15d, 1
    xor     ecx, ecx
.mnl:
    cmp     ecx, r12d
    jge     .mnld
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    cmp     eax, r13d
    jne     .mnk
    mov     eax, r9d
.mnk:
    imul    eax, r15d
    add     r8d, eax
    imul    r15d, r15d, 10
    inc     ecx
    jmp     .mnl
.mnld:
    mov     eax, r14d
    sub     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

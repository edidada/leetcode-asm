; LeetCode 1073. Adding Two Negabinary Numbers
; int* addNegabinary(int* arr1, int arr1Size, int* arr2, int arr2Size, int* returnSize)
;
; 从低位往高位逐位相加，进位规则是 -2 进制：
;   bit = sum & 1; carry = (bit - sum) / 2  （结果一定是偶数，右移即精确除 2）
; 最高位可能继续产生进位，所以循环条件是 i>=0 || j>=0 || carry!=0。

extern malloc

section .bss
align 4
nb_tmp: resd 4096

section .text
global addNegabinary
addNegabinary:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx
    mov     r14d, ecx
    mov     r15, r8

    lea     rbp, [rel nb_tmp]
    mov     r9d, r12d
    dec     r9d
    mov     r10d, r14d
    dec     r10d
    xor     r11d, r11d
    xor     eax, eax
.loop:
    test    r9d, r9d
    js      .c1
    jmp     .go
.c1:
    test    r10d, r10d
    js      .c2
    jmp     .go
.c2:
    test    eax, eax
    jz      .done
.go:
    test    r9d, r9d
    js      .sk1
    movsxd  rcx, r9d
    add     eax, [rbx + rcx*4]
    dec     r9d
.sk1:
    test    r10d, r10d
    js      .sk2
    movsxd  rcx, r10d
    add     eax, [r13 + rcx*4]
    dec     r10d
.sk2:
    mov     ecx, eax
    and     ecx, 1
    mov     edx, ecx
    sub     edx, eax
    sar     edx, 1
    mov     eax, edx
    mov     [rbp + r11*4], ecx
    inc     r11d
    jmp     .loop
.done:
    cmp     r11d, 1
    jle     .alloc
    mov     ecx, r11d
    dec     ecx
    movsxd  rcx, ecx
    cmp     dword [rbp + rcx*4], 0
    jne     .alloc
    dec     r11d
    jmp     .done
.alloc:
    mov     [rsp + 0], r11d
    movsxd  rdi, r11d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     rbx, rax
    mov     r11d, [rsp + 0]
    xor     ecx, ecx
.rev:
    cmp     ecx, r11d
    jge     .revd
    mov     eax, r11d
    dec     eax
    sub     eax, ecx
    movsxd  rdx, eax
    mov     edx, [rbp + rdx*4]
    movsxd  rax, ecx
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .rev
.revd:
    mov     [r15], r11d
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
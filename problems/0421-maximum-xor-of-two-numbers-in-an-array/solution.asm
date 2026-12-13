; LeetCode 421. Maximum XOR of Two Numbers in an Array
; int findMaximumXOR(int *nums, int numsSize)
;
; 31 位二进制 Trie：对每个数先查询与已有数异或的最大值，再插入。

default rel

section .bss
align 4
ch0421: resd 640005
ch1421: resd 640005
cnt421: resd 1

section .text

global findMaximumXOR
findMaximumXOR:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel ch0421]
    lea     r15, [rel ch1421]
    mov     eax, r13d
    imul    eax, eax, 31
    add     eax, 2
    xor     ecx, ecx
.z421:
    cmp     ecx, eax
    jge     .z421d
    mov     dword [r14 + rcx*4], 0
    mov     dword [r15 + rcx*4], 0
    inc     ecx
    jmp     .z421
.z421d:
    mov     dword [cnt421], 1

    xor     r9d, r9d
    xor     ebp, ebp
.num:
    cmp     ebp, r13d
    jge     .num_done
    movsxd  rax, ebp
    mov     r8d, [r12 + rax*4]
    test    ebp, ebp
    jz      .insert
    xor     r10d, r10d
    xor     r11d, r11d
    mov     ebx, 30
.qbit:
    cmp     ebx, 0
    jl      .qbit_done
    mov     ecx, ebx
    mov     edx, r8d
    shr     edx, cl
    and     edx, 1
    test    edx, edx
    jz      .q_want1
    mov     eax, [r14 + r11*4]
    test    eax, eax
    jz      .q_take1
    bts     r10d, ebx
    mov     r11d, eax
    jmp     .qnext
.q_take1:
    mov     r11d, [r15 + r11*4]
    jmp     .qnext
.q_want1:
    mov     eax, [r15 + r11*4]
    test    eax, eax
    jz      .q_take0
    bts     r10d, ebx
    mov     r11d, eax
    jmp     .qnext
.q_take0:
    mov     r11d, [r14 + r11*4]
.qnext:
    dec     ebx
    jmp     .qbit
.qbit_done:
    cmp     r10d, r9d
    jle     .insert
    mov     r9d, r10d
.insert:
    xor     r11d, r11d
    mov     ebx, 30
.ibit:
    cmp     ebx, 0
    jl      .ibit_done
    mov     ecx, ebx
    mov     edx, r8d
    shr     edx, cl
    and     edx, 1
    test    edx, edx
    jz      .i_zero
    mov     eax, [r15 + r11*4]
    test    eax, eax
    jnz     .i_have1
    mov     eax, [cnt421]
    inc     dword [cnt421]
    mov     [r15 + r11*4], eax
.i_have1:
    mov     r11d, eax
    jmp     .inext
.i_zero:
    mov     eax, [r14 + r11*4]
    test    eax, eax
    jnz     .i_have0
    mov     eax, [cnt421]
    inc     dword [cnt421]
    mov     [r14 + r11*4], eax
.i_have0:
    mov     r11d, eax
.inext:
    dec     ebx
    jmp     .ibit
.ibit_done:
    inc     ebp
    jmp     .num
.num_done:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
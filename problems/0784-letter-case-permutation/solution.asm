; LeetCode 784. Letter Case Permutation
; char** letterCasePermutation(char* s, int* returnSize)
;
; 枚举字母大小写的位掩码 0..2^r-1，每个掩码生成一份副本。

extern malloc
extern strlen
extern memcpy

section .bss
align 4
postab: resd 32

section .text
global letterCasePermutation
letterCasePermutation:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12, rsi
    call    strlen wrt ..plt
    mov     r13d, eax

    lea     rdi, [rel postab]
    xor     ecx, ecx
    xor     r15d, r15d
.scan:
    cmp     ecx, r13d
    jge     .scan_done
    movsxd  rax, ecx
    movzx   edx, byte [rbx + rax]
    mov     r8d, edx
    or      r8d, 0x20
    cmp     r8d, 'a'
    jb      .scan_n
    cmp     r8d, 'z'
    ja      .scan_n
    mov     [rdi + r15*4], ecx
    inc     r15d
.scan_n:
    inc     ecx
    jmp     .scan

.scan_done:
    mov     ecx, r15d
    mov     eax, 1
    shl     eax, cl
    mov     ebp, eax
    mov     [r12], eax

    movsxd  rdi, ebp
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     r14, rax

    xor     r8d, r8d          ; mask
.mask_l:
    cmp     r8d, ebp
    jge     .mask_done
    lea     edi, [r13d + 1]
    movsxd  rdi, edi
    push    r8
    call    malloc wrt ..plt
    pop     r8
    movsxd  r9, r8d
    mov     [r14 + r9*8], rax
    mov     rdi, rax
    mov     rsi, rbx
    lea     edx, [r13d + 1]
    push    r8
    call    memcpy wrt ..plt
    pop     r8

    movsxd  r10, r8d
    mov     r11, [r14 + r10*8]
    lea     rsi, [rel postab]
    xor     ecx, ecx
.bit_l:
    cmp     ecx, r15d
    jge     .bit_done
    mov     edx, r8d
    mov     eax, ecx
    mov     r9d, ecx
    shr     edx, cl
    test    edx, 1
    movsxd  rdx, dword [rsi + r9*4]
    movzx   eax, byte [r11 + rdx]
    jz      .lower
    and     eax, ~0x20
    jmp     .store
.lower:
    or      eax, 0x20
.store:
    mov     [r11 + rdx], al
    inc     ecx
    jmp     .bit_l
.bit_done:
    inc     r8d
    jmp     .mask_l

.mask_done:
    mov     eax, ebp
    mov     rax, r14

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 3404. Count Special Subsequences
; long long numberOfSubsequences(int* nums, int numsSize)
;
default rel

section .bss
align 4
rc4:    resd 1002001

section .text
global numberOfSubsequences
numberOfSubsequences:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 64
    mov     r12, rdi
    mov     r13d, esi
    lea     rbx, [rel rc4]
    mov     rdi, rbx
    mov     ecx, 1002001
    xor     eax, eax
    rep stosd
    xor     r14d, r14d
    xor     r15d, r15d
.rl:
    cmp     r15d, r13d
    jge     .rd
    lea     eax, [r15d - 2]
    test    eax, eax
    js      .ins
    mov     [rsp+8], eax
    xor     ecx, ecx
.pl:
    mov     eax, [rsp+8]
    dec     eax
    cmp     ecx, eax
    jge     .pld
    mov     [rsp+16], ecx
    movsxd  rax, ecx
    mov     edi, [r12 + rax*4]
    movsxd  rax, dword [rsp+8]
    mov     esi, [r12 + rax*4]
    call    key_of
    cdqe
    inc     dword [rbx + rax*4]
    mov     ecx, [rsp+16]
    inc     ecx
    jmp     .pl
.pld:
.ins:
    lea     eax, [r15d + 2]
    mov     [rsp+24], eax
.sl:
    mov     eax, [rsp+24]
    cmp     eax, r13d
    jge     .sld
    movsxd  rax, eax
    mov     edi, [r12 + rax*4]
    movsxd  rax, r15d
    mov     esi, [r12 + rax*4]
    call    key_of
    cdqe
    movsxd  rax, dword [rbx + rax*4]
    add     r14, rax
    inc     dword [rsp+24]
    jmp     .sl
.sld:
    inc     r15d
    jmp     .rl
.rd:
    mov     rax, r14
    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---- 内部：约分后的比值键 (a/g)*1001 + (b/g)，edi = a，esi = b ----
key_of:
    mov     r8d, edi
    mov     r9d, esi
    mov     eax, edi
    mov     ecx, esi
.kg:
    test    ecx, ecx
    jz      .kgd
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .kg
.kgd:
    mov     r10d, eax
    mov     eax, r8d
    xor     edx, edx
    div     r10d
    imul    eax, 1001
    mov     r11d, eax
    mov     eax, r9d
    xor     edx, edx
    div     r10d
    add     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 3409. Longest Subsequence With Decreasing Adjacent Difference
; int longestSubsequence(int* nums, int numsSize)
;
default rel

section .bss
align 4
e_bst:  resd 90605
e_suf:  resd 90605
e_tmp:  resd 305
e_psm:  resd 305

section .text
global longestSubsequence
longestSubsequence:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32
    mov     r12, rdi
    mov     r13d, esi
    lea     rbx, [rel e_bst]
    lea     rbp, [rel e_suf]
    mov     rdi, rbx
    mov     ecx, 90605
    xor     eax, eax
    rep stosd
    mov     rdi, rbp
    mov     ecx, 90605
    xor     eax, eax
    rep stosd
    lea     r14, [rel e_tmp]
    lea     r15, [rel e_psm]
    mov     r8d, 1
    xor     r11d, r11d
.xl:
    cmp     r11d, r13d
    jge     .xd
    movsxd  rax, r11d
    mov     r10d, [r12 + rax*4]
    mov     eax, r10d
    imul    eax, 301
    mov     [rsp], eax
    xor     ecx, ecx
.cp:
    cmp     ecx, 301
    jge     .cpd
    movsxd  rdx, eax
    add     rdx, rcx
    mov     edx, [rbx + rdx*4]
    mov     [r14 + rcx*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    xor     edx, edx
    mov     ecx, 300
.sf:
    test    ecx, ecx
    js      .sfd
    mov     eax, [r14 + rcx*4]
    cmp     eax, edx
    jle     .sfk
    mov     edx, eax
.sfk:
    mov     [r15 + rcx*4], edx
    dec     ecx
    jmp     .sf
.sfd:
    mov     r9d, 1
    mov     ecx, 1
.vl:
    cmp     ecx, 301
    jge     .vd
    mov     eax, r10d
    sub     eax, ecx
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx
    mov     [rsp+8], eax
    cmp     ecx, r10d
    jne     .nv
    movsxd  rdx, eax
    mov     edx, [r15 + rdx*4]
    jmp     .got
.nv:
    mov     eax, ecx
    imul    eax, 301
    add     eax, [rsp+8]
    cdqe
    mov     edx, [rbp + rax*4]
.got:
    inc     edx
    mov     eax, [rsp]
    add     eax, [rsp+8]
    cdqe
    cmp     edx, [rbx + rax*4]
    jle     .vn
    mov     [rbx + rax*4], edx
.vn:
    cmp     edx, r9d
    jle     .v2
    mov     r9d, edx
.v2:
    inc     ecx
    jmp     .vl
.vd:
    mov     eax, [rsp]
    add     eax, 300
    cdqe
    xor     edx, edx
    mov     ecx, 300
.rs:
    test    ecx, ecx
    js      .rsd
    mov     esi, [rbx + rax*4]
    cmp     esi, edx
    jle     .rsk
    mov     edx, esi
.rsk:
    mov     [rbp + rax*4], edx
    dec     ecx
    dec     rax
    jmp     .rs
.rsd:
    cmp     r9d, r8d
    jle     .xn
    mov     r8d, r9d
.xn:
    inc     r11d
    jmp     .xl
.xd:
    mov     eax, r8d
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

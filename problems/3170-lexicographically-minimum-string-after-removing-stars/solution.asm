; LeetCode 3170. Lexicographically Minimum String After Removing Stars
; char* clearStars(char* s)
;
default rel

section .bss
cl_out:     resb 100005
cl_nx:      resd 100005
cl_rm:      resb 100005

section .text
global clearStars
clearStars:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 160
    mov     r12, rdi
    xor     eax, eax
.sl:
    cmp     byte [r12 + rax], 0
    je      .sd
    inc     rax
    jmp     .sl
.sd:
    mov     r13, rax
    lea     rdi, [rel cl_rm]
    mov     rcx, r13
    xor     eax, eax
    rep stosb
    xor     ecx, ecx
.hi:
    cmp     ecx, 26
    jge     .hd
    mov     dword [rsp + rcx*4], -1
    inc     ecx
    jmp     .hi
.hd:
    lea     r14, [rel cl_nx]
    lea     rbx, [rel cl_rm]
    xor     r15, r15
.lp:
    cmp     r15, r13
    jge     .lpd
    movzx   eax, byte [r12 + r15]
    cmp     al, 42
    jne     .letter
    mov     byte [rbx + r15], 1
    xor     ecx, ecx
.fs:
    cmp     ecx, 26
    jge     .nxt
    cmp     dword [rsp + rcx*4], 0
    jge     .found
    inc     ecx
    jmp     .fs
.found:
    movsxd  rax, dword [rsp + rcx*4]
    mov     byte [rbx + rax], 1
    mov     edx, [r14 + rax*4]
    mov     [rsp + rcx*4], edx
    jmp     .nxt
.letter:
    sub     eax, 97
    cdqe
    mov     edx, [rsp + rax*4]
    mov     [r14 + r15*4], edx
    mov     [rsp + rax*4], r15d
.nxt:
    inc     r15
    jmp     .lp
.lpd:
    lea     rdi, [rel cl_out]
    xor     ecx, ecx
    xor     edx, edx
.cp2:
    cmp     rcx, r13
    jge     .cp2d
    cmp     byte [rbx + rcx], 0
    jne     .sk
    mov     al, [r12 + rcx]
    mov     [rdi + rdx], al
    inc     rdx
.sk:
    inc     rcx
    jmp     .cp2
.cp2d:
    mov     byte [rdi + rdx], 0
    lea     rax, [rel cl_out]
    add     rsp, 160
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

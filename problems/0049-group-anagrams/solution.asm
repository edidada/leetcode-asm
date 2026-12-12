; LeetCode 49. Group Anagrams
; char ***groupAnagrams(char **strs, int strsSize, int *returnSize, int **returnColumnSizes)

default rel

extern malloc

%define MAXG 256
%define MAXITEMS 128
%define SIGSZ 104

section .bss
align 8
ga_gsig:   resb MAXG * SIGSZ
ga_cnt:    resd MAXG
ga_items:  resq MAXG * MAXITEMS
ga_g:      resd 1
ga_out:    resq 1
ga_cols:   resq 1
ga_idx:    resd 1
ga_curcnt: resd 1

section .text

global groupAnagrams
groupAnagrams:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 128

    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15, rcx
    xor     r9d, r9d
    xor     r10d, r10d
.iloop:
    cmp     r9d, r13d
    jge     .build
    lea     rdi, [rsp]
    xor     eax, eax
    mov     ecx, 26
    rep stosd
    movsxd  rcx, r9d
    mov     rsi, [r12 + rcx*8]
.pl:
    movzx   edx, byte [rsi]
    test    dl, dl
    jz      .pld
    sub     edx, 97
    movsxd  rdx, edx
    inc     dword [rsp + rdx*4]
    inc     rsi
    jmp     .pl
.pld:
    xor     ecx, ecx
.gloop:
    cmp     ecx, r10d
    jge     .newg
    mov     eax, ecx
    imul    eax, eax, SIGSZ
    lea     rsi, [rel ga_gsig]
    add     rsi, rax
    xor     edx, edx
.cmp:
    cmp     edx, 26
    jge     .found
    mov     eax, [rsp + rdx*4]
    mov     ebx, [rsi + rdx*4]
    cmp     eax, ebx
    jne     .nextg
    inc     edx
    jmp     .cmp
.nextg:
    inc     ecx
    jmp     .gloop
.found:
    mov     r11d, ecx
    jmp     .append
.newg:
    mov     eax, r10d
    imul    eax, eax, SIGSZ
    lea     rsi, [rel ga_gsig]
    add     rsi, rax
    xor     edx, edx
.ncp:
    cmp     edx, 26
    jge     .ncpd
    mov     eax, [rsp + rdx*4]
    mov     [rsi + rdx*4], eax
    inc     edx
    jmp     .ncp
.ncpd:
    lea     rdi, [rel ga_cnt]
    movsxd  rax, r10d
    mov     dword [rdi + rax*4], 0
    mov     r11d, r10d
    inc     r10d
.append:
    lea     rdi, [rel ga_cnt]
    movsxd  rax, r11d
    mov     edx, [rdi + rax*4]
    imul    eax, r11d, MAXITEMS
    add     eax, edx
    movsxd  rax, eax
    lea     rsi, [rel ga_items]
    movsxd  rcx, r9d
    mov     rdx, [r12 + rcx*8]
    mov     [rsi + rax*8], rdx
    lea     rdi, [rel ga_cnt]
    movsxd  rax, r11d
    inc     dword [rdi + rax*4]
    inc     r9d
    jmp     .iloop

.build:
    mov     [rel ga_g], r10d
    mov     edi, r10d
    shl     edi, 3
    test    edi, edi
    jnz     .m1
    mov     edi, 8
.m1:
    call    malloc wrt ..plt
    mov     [rel ga_out], rax
    mov     edi, [rel ga_g]
    shl     edi, 2
    test    edi, edi
    jnz     .m2
    mov     edi, 4
.m2:
    call    malloc wrt ..plt
    mov     [rel ga_cols], rax
    mov     dword [rel ga_idx], 0
.gb:
    mov     eax, [rel ga_idx]
    cmp     eax, [rel ga_g]
    jge     .fill
    lea     rdi, [rel ga_cnt]
    movsxd  rcx, eax
    mov     edx, [rdi + rcx*4]
    mov     [rel ga_curcnt], edx
    mov     edi, edx
    shl     edi, 3
    test    edi, edi
    jnz     .m3
    mov     edi, 8
.m3:
    call    malloc wrt ..plt
    mov     rdi, rax
    mov     rdx, [rel ga_out]
    mov     ecx, [rel ga_idx]
    movsxd  rcx, ecx
    mov     [rdx + rcx*8], rdi
    mov     rdx, [rel ga_cols]
    mov     esi, [rel ga_curcnt]
    mov     [rdx + rcx*4], esi
    mov     r8d, [rel ga_idx]
    imul    r8d, r8d, MAXITEMS
    lea     rsi, [rel ga_items]
    xor     ecx, ecx
.icp:
    cmp     ecx, [rel ga_curcnt]
    jge     .icpd
    mov     eax, r8d
    add     eax, ecx
    movsxd  rax, eax
    mov     rdx, [rsi + rax*8]
    movsxd  rax, ecx
    mov     [rdi + rax*8], rdx
    inc     ecx
    jmp     .icp
.icpd:
    inc     dword [rel ga_idx]
    jmp     .gb

.fill:
    mov     eax, [rel ga_g]
    mov     [r14], eax
    mov     rax, [rel ga_cols]
    mov     [r15], rax
    mov     rax, [rel ga_out]

    add     rsp, 128
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

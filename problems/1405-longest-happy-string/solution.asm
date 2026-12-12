; LeetCode 1405. Longest Happy String
; char* longestDiverseString(int a, int b, int c)
;
; 每步贪心地在「不会造成连续三个相同」的字符里选剩余最多的那个。

section .bss
align 16
cn05: resd 4
ob05: resb 100005

section .text
global longestDiverseString
longestDiverseString:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    lea     r8, [rel cn05]
    mov     [r8], edi
    mov     [r8 + 4], esi
    mov     [r8 + 8], edx

    lea     r9, [rel ob05]
    xor     r10d, r10d                ; 长度
.loop:
    mov     r11d, -1                  ; 选中字符
    mov     r12d, -1                  ; 对应剩余数
    xor     ecx, ecx
.try:
    cmp     ecx, 3
    jge     .tried
    mov     eax, [r8 + rcx*4]
    test    eax, eax
    jle     .nx
    ; 是否会造成三个连续相同
    cmp     r10d, 2
    jl      .ok
    mov     edx, r10d
    sub     edx, 1
    movsxd  rdx, edx
    movzx   edx, byte [r9 + rdx]
    sub     edx, 'a'
    cmp     edx, ecx
    jne     .ok
    mov     edx, r10d
    sub     edx, 2
    movsxd  rdx, edx
    movzx   edx, byte [r9 + rdx]
    sub     edx, 'a'
    cmp     edx, ecx
    je      .nx
.ok:
    cmp     eax, r12d
    jle     .nx
    mov     r12d, eax
    mov     r11d, ecx
.nx:
    inc     ecx
    jmp     .try
.tried:
    test    r11d, r11d
    js      .fin
    lea     eax, [r11 + 'a']
    movsxd  rdx, r10d
    mov     [r9 + rdx], al
    inc     r10d
    movsxd  rdx, r11d
    dec     dword [r8 + rdx*4]
    jmp     .loop
.fin:
    movsxd  rax, r10d
    mov     byte [r9 + rax], 0
    mov     rax, r9
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

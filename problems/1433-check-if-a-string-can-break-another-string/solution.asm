; LeetCode 1433. Check If a String Can Break Another String
; bool checkIfCanBreak(char* s1, char* s2)
;
; 计数排序后比较前缀和：s1 能"打碎" s2 当且仅当对每个字符阈值，
; s1 中 <= 该阈值的字符数不多于 s2。两个方向都试一次。

section .bss
c133: resd 26
c233: resd 26

section .text
global checkIfCanBreak
checkIfCanBreak:
    push    rbx
    push    r12
    push    r13

    mov     rbx, rdi
    mov     r12, rsi

    lea     rdi, [rel c133]
    xor     eax, eax
    mov     ecx, 26
    rep stosd
    lea     rdi, [rel c233]
    mov     ecx, 26
    rep stosd

    lea     r9, [rel c133]
    lea     r10, [rel c233]

    xor     ecx, ecx
.a1:
    movzx   eax, byte [rbx + rcx]
    test    eax, eax
    jz      .a1d
    sub     eax, 'a'
    movsxd  rdx, eax
    inc     dword [r9 + rdx*4]
    inc     ecx
    jmp     .a1
.a1d:
    xor     ecx, ecx
.a2:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .a2d
    sub     eax, 'a'
    movsxd  rdx, eax
    inc     dword [r10 + rdx*4]
    inc     ecx
    jmp     .a2
.a2d:
    xor     r11d, r11d               ; acc1
    xor     r13d, r13d               ; acc2
    xor     ecx, ecx
.acc:
    cmp     ecx, 26
    jge     .accd
    movsxd  rax, ecx
    add     r11d, [r9 + rax*4]
    add     r13d, [r10 + rax*4]
    mov     [r9 + rax*4], r11d
    mov     [r10 + rax*4], r13d
    inc     ecx
    jmp     .acc
.accd:
    mov     r13d, 1
    xor     ecx, ecx
.ca:
    cmp     ecx, 26
    jge     .cad
    movsxd  rax, ecx
    mov     edx, [r9 + rax*4]
    cmp     edx, [r10 + rax*4]
    jle     .can
    xor     r13d, r13d
.can:
    inc     ecx
    jmp     .ca
.cad:
    test    r13d, r13d
    jnz     .true
    mov     r13d, 1
    xor     ecx, ecx
.cb:
    cmp     ecx, 26
    jge     .cbd
    movsxd  rax, ecx
    mov     edx, [r10 + rax*4]
    cmp     edx, [r9 + rax*4]
    jle     .cbn
    xor     r13d, r13d
.cbn:
    inc     ecx
    jmp     .cb
.cbd:
    test    r13d, r13d
    jnz     .true
    xor     eax, eax
    jmp     .ret
.true:
    mov     eax, 1
.ret:
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

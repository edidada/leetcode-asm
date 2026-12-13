; 820. Short Encoding of Words
; int minimumLengthEncoding(char **words, int wordsSize)
; 按长度降序排列，若某词是已保留词的后缀则跳过，否则累加 len+1。
default rel
section .bss
len820: resd 2100
ord820: resd 2100
section .text
global minimumLengthEncoding
minimumLengthEncoding:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel len820]
    lea     r15, [rel ord820]
    xor     ecx, ecx
.len:
    cmp     ecx, r13d
    jge     .srt
    movsxd  rax, ecx
    mov     rdx, [r12 + rax*8]
    xor     r8d, r8d
.len2:
    cmp     byte [rdx + r8], 0
    je      .len3
    inc     r8d
    jmp     .len2
.len3:
    mov     [r14 + rax*4], r8d
    mov     [r15 + rax*4], ecx
    inc     ecx
    jmp     .len
.srt:
    mov     ecx, 1
.so:
    cmp     ecx, r13d
    jge     .build
    movsxd  rax, ecx
    mov     edx, [r15 + rax*4]
    movsxd  r8, edx
    mov     r9d, [r14 + r8*4]
    mov     r10d, ecx
.si:
    test    r10d, r10d
    jz      .sp
    movsxd  r11, r10d
    dec     r11
    movsxd  rbx, dword [r15 + r11*4]
    mov     eax, [r14 + rbx*4]
    cmp     eax, r9d
    jge     .sp
    mov     [r15 + r11*4 + 4], ebx
    dec     r10d
    jmp     .si
.sp:
    movsxd  r11, r10d
    mov     [r15 + r11*4], edx
    inc     ecx
    jmp     .so
.build:
    xor     r9d, r9d
    xor     ecx, ecx
.bl:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    movsxd  rbx, dword [r15 + rax*4]
    mov     r10, [r12 + rbx*8]
    mov     r11d, [r14 + rbx*4]
    xor     edx, edx
.ck:
    cmp     edx, ecx
    jge     .add
    movsxd  rax, edx
    movsxd  rax, dword [r15 + rax*4]
    mov     rsi, [r12 + rax*8]
    mov     eax, [r14 + rax*4]
    sub     eax, r11d
    movsxd  rbp, eax
    xor     edi, edi
.cmp:
    cmp     edi, r11d
    jge     .next
    movsxd  rax, edi
    movzx   eax, byte [r10 + rax]
    movsxd  r8, edi
    add     r8, rbp
    movzx   r8d, byte [rsi + r8]
    cmp     eax, r8d
    jne     .add
    inc     edi
    jmp     .cmp
.next:
    inc     ecx
    jmp     .bl
.add:
    lea     eax, [r11d + 1]
    add     r9d, eax
    inc     ecx
    jmp     .bl
.done:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits
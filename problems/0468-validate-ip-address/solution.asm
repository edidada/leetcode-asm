; LeetCode 468. Validate IP Address
; char *validIPAddress(char *queryIP)

default rel

section .data
s468_v4: db 'IPv4', 0
s468_v6: db 'IPv6', 0
s468_no: db 'Neither', 0

section .text

; int chk4(char *s)
chk4:
    xor     ecx, ecx
.part:
    cmp     ecx, 4
    jge     .bad
    xor     edx, edx
    xor     r8d, r8d
.dig:
    movsx   eax, byte [rdi]
    cmp     al, '0'
    jb      .digend
    cmp     al, '9'
    ja      .digend
    cmp     r8d, 3
    jge     .bad
    cmp     al, '0'
    jne     .store
    movsx   eax, byte [rdi + 1]
    cmp     al, '0'
    jb      .store
    cmp     al, '9'
    jbe     .bad
.store:
    movsx   eax, byte [rdi]
    sub     eax, '0'
    imul    edx, edx, 10
    add     edx, eax
    inc     r8d
    inc     rdi
    jmp     .dig
.digend:
    test    r8d, r8d
    jz      .bad
    cmp     edx, 255
    ja      .bad
    inc     ecx
    cmp     ecx, 4
    jge     .tail
    cmp     byte [rdi], '.'
    jne     .bad
    inc     rdi
    jmp     .part
.tail:
    cmp     byte [rdi], 0
    jne     .bad
    mov     eax, 1
    ret
.bad:
    xor     eax, eax
    ret

; int chk6(char *s)
chk6:
    xor     ecx, ecx
.part:
    cmp     ecx, 8
    jge     .bad
    xor     r8d, r8d
.dig:
    movsx   eax, byte [rdi]
    cmp     al, '0'
    jb      .digend
    cmp     al, '9'
    jbe     .okdig
    or      al, 0x20
    cmp     al, 'a'
    jb      .digend
    cmp     al, 'f'
    ja      .digend
.okdig:
    cmp     r8d, 4
    jge     .bad
    inc     r8d
    inc     rdi
    jmp     .dig
.digend:
    test    r8d, r8d
    jz      .bad
    inc     ecx
    cmp     ecx, 8
    jge     .tail
    cmp     byte [rdi], ':'
    jne     .bad
    inc     rdi
    jmp     .part
.tail:
    cmp     byte [rdi], 0
    jne     .bad
    mov     eax, 1
    ret
.bad:
    xor     eax, eax
    ret

global validIPAddress
validIPAddress:
    push    rbx
    mov     rbx, rdi
    call    chk4
    test    eax, eax
    jnz     .v4
    mov     rdi, rbx
    call    chk6
    test    eax, eax
    jnz     .v6
    lea     rax, [rel s468_no]
    pop     rbx
    ret
.v4:
    lea     rax, [rel s468_v4]
    pop     rbx
    ret
.v6:
    lea     rax, [rel s468_v6]
    pop     rbx
    ret
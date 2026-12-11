; LeetCode 1616. Split Two Strings to Make Palindrome
; bool checkPalindromeFormation(char* a, char* b)

section .text
; rdi/ rsi 两个字符串，返回 eax=1 表示可形成回文
; 先按 s1 前段 + s2 后段匹配，再检查剩下的中段是否为回文（s1 或 s2 任一是即可）
try16:
    push    rbx
    mov     rbx, rdi
    xor     ecx, ecx                 ; 长度
.len:
    movsxd  rax, ecx
    cmp     byte [rbx + rax], 0
    je      .lend
    inc     ecx
    jmp     .len
.lend:
    mov     r8d, ecx
    dec     r8d                      ; j
    xor     r9d, r9d                 ; i
.cmp:
    cmp     r9d, r8d
    jge     .mid
    movsxd  rax, r9d
    movzx   edx, byte [rbx + rax]
    movsxd  rax, r8d
    movzx   r10d, byte [rsi + rax]
    cmp     edx, r10d
    jne     .mid
    inc     r9d
    dec     r8d
    jmp     .cmp
.mid:
    ; 检查 s1[i..j] 是否回文
    mov     r10d, r9d
    mov     r11d, r8d
.c1:
    cmp     r10d, r11d
    jge     .yes
    movsxd  rax, r10d
    movzx   edx, byte [rbx + rax]
    movsxd  rax, r11d
    cmp     dl, [rbx + rax]
    jne     .try2
    inc     r10d
    dec     r11d
    jmp     .c1
.try2:
    ; 检查 s2[i..j] 是否回文
    mov     r10d, r9d
    mov     r11d, r8d
.c2:
    cmp     r10d, r11d
    jge     .yes
    movsxd  rax, r10d
    movzx   edx, byte [rsi + rax]
    movsxd  rax, r11d
    cmp     dl, [rsi + rax]
    jne     .no
    inc     r10d
    dec     r11d
    jmp     .c2
.yes:
    mov     eax, 1
    pop     rbx
    ret
.no:
    xor     eax, eax
    pop     rbx
    ret

global checkPalindromeFormation
checkPalindromeFormation:
    push    rbx
    push    r12
    mov     rbx, rdi
    mov     r12, rsi
    call    try16
    test    eax, eax
    jnz     .y
    mov     rdi, r12
    mov     rsi, rbx
    call    try16
    jmp     .r
.y:
    mov     eax, 1
.r:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

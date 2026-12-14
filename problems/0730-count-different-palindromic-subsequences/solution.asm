; LeetCode 730. Count Different Palindromic Subsequences
default rel
section .bss
nxt730: resd 4004
prv730: resd 4004
dp730:  resd 1002001
section .text
global countPalindromicSubsequences
extern strlen

; countPalindromicSubsequences(rdi = s) -> eax
countPalindromicSubsequences:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r12, rdi
    call strlen wrt ..plt
    mov r13d, eax
    lea r9, [rel nxt730]
    lea r10, [rel prv730]
    lea r11, [rel dp730]
    mov ecx, r13d
    shl ecx, 2
    xor edx, edx
.sent:
    cmp edx, 4
    jge .nxtbuild
    mov eax, ecx
    add eax, edx
    movsxd rax, eax
    mov [r9+rax*4], r13d
    inc edx
    jmp .sent
.nxtbuild:
    lea r14d, [r13d-1]
.nb:
    cmp r14d, 0
    jl .prvbuild
    mov eax, r14d
    shl eax, 2
    movsxd rax, eax
    mov ecx, r14d
    inc ecx
    shl ecx, 2
    movsxd rcx, ecx
    mov edx, [r9+rcx*4]
    mov [r9+rax*4], edx
    mov edx, [r9+rcx*4+4]
    mov [r9+rax*4+4], edx
    mov edx, [r9+rcx*4+8]
    mov [r9+rax*4+8], edx
    mov edx, [r9+rcx*4+12]
    mov [r9+rax*4+12], edx
    movsxd rcx, r14d
    movzx edx, byte [r12+rcx]
    sub edx, 97
    mov ecx, r14d
    shl ecx, 2
    add ecx, edx
    movsxd rcx, ecx
    mov [r9+rcx*4], r14d
    dec r14d
    jmp .nb
.prvbuild:
    mov dword [r10], -1
    mov dword [r10+4], -1
    mov dword [r10+8], -1
    mov dword [r10+12], -1
    movzx edx, byte [r12]
    sub edx, 97
    movsxd rdx, edx
    mov dword [r10+rdx*4], 0
    mov r14d, 1
.pb:
    cmp r14d, r13d
    jge .dpinit
    mov eax, r14d
    shl eax, 2
    movsxd rax, eax
    mov ecx, r14d
    dec ecx
    shl ecx, 2
    movsxd rcx, ecx
    mov edx, [r10+rcx*4]
    mov [r10+rax*4], edx
    mov edx, [r10+rcx*4+4]
    mov [r10+rax*4+4], edx
    mov edx, [r10+rcx*4+8]
    mov [r10+rax*4+8], edx
    mov edx, [r10+rcx*4+12]
    mov [r10+rax*4+12], edx
    movsxd rcx, r14d
    movzx edx, byte [r12+rcx]
    sub edx, 97
    mov ecx, r14d
    shl ecx, 2
    add ecx, edx
    movsxd rcx, ecx
    mov [r10+rcx*4], r14d
    inc r14d
    jmp .pb
.dpinit:
    lea r14d, [r13d-1]
.di:
    cmp r14d, 0
    jl .done
    mov ebx, r14d
.dj:
    cmp ebx, r13d
    jge .dinext
    mov dword [rsp+8], 0
    xor r15d, r15d
.dc:
    cmp r15d, 4
    jge .dcend
    mov ecx, r14d
    shl ecx, 2
    add ecx, r15d
    movsxd rcx, ecx
    mov eax, [r9+rcx*4]
    cmp eax, ebx
    jg .dcnext
    mov ecx, ebx
    shl ecx, 2
    add ecx, r15d
    movsxd rcx, ecx
    mov edx, [r10+rcx*4]
    cmp eax, edx
    jne .dlong
    inc dword [rsp+8]
    jmp .dcnext
.dlong:
    add dword [rsp+8], 2
    mov ecx, eax
    inc ecx
    mov esi, edx
    dec esi
    cmp ecx, esi
    jg .dcnext
    imul ecx, ecx, 1000
    add ecx, esi
    movsxd rcx, ecx
    mov eax, [r11+rcx*4]
    add [rsp+8], eax
.dcnext:
    inc r15d
    jmp .dc
.dcend:
    mov eax, r14d
    imul eax, eax, 1000
    add eax, ebx
    movsxd rcx, eax
    mov eax, [rsp+8]
    mov esi, 1000000007
    xor edx, edx
    div esi
    mov [r11+rcx*4], edx
    inc ebx
    jmp .dj
.dinext:
    dec r14d
    jmp .di
.done:
    mov eax, r13d
    dec eax
    movsxd rcx, eax
    mov eax, [r11+rcx*4]
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 564. Find the Closest Palindrome
default rel
section .bss
x564: resq 1
best564: resq 1
bd564: resq 1
pre564: resb 32
tmp564: resb 32
cand564: resb 48
section .text
global nearestPalindromic
extern malloc

; mir564(rdi=前缀, esi=前缀长, edx=总长, rcx=输出)
mir564:
    mov r8, rcx
    xor r9d, r9d
.cp:
    cmp r9d, esi
    jge .cpd
    movzx eax, byte [rdi+r9]
    mov [r8+r9], al
    inc r9d
    jmp .cp
.cpd:
    mov r10d, edx
    sub r10d, esi
    xor r11d, r11d
.tl:
    cmp r11d, r10d
    jge .tld
    mov eax, r10d
    dec eax
    sub eax, r11d
    movzx ecx, byte [rdi+rax]
    mov eax, esi
    add eax, r11d
    cdqe
    mov [r8+rax], cl
    inc r11d
    jmp .tl
.tld:
    mov eax, edx
    cdqe
    mov byte [r8+rax], 0
    ret

; dec564(rdi=src, esi=长, rdx=out) -> eax=新长，0 表示长度变化（无效）
dec564:
    xor ecx, ecx
.cp:
    cmp ecx, esi
    jge .cpd
    movzx eax, byte [rdi+rcx]
    mov [rdx+rcx], al
    inc ecx
    jmp .cp
.cpd:
    mov ecx, esi
.dec1:
    dec ecx
    js .bad
    cmp byte [rdx+rcx], '0'
    je .set9
    dec byte [rdx+rcx]
    jmp .ok
.set9:
    mov byte [rdx+rcx], '9'
    jmp .dec1
.ok:
    cmp esi, 1
    je .rok
    cmp byte [rdx], '0'
    je .bad
.rok:
    mov eax, esi
    ret
.bad:
    xor eax, eax
    ret

; inc564(rdi=src, esi=长, rdx=out) -> eax=新长，0 表示长度变化（无效）
inc564:
    xor ecx, ecx
.cp:
    cmp ecx, esi
    jge .cpd
    movzx eax, byte [rdi+rcx]
    mov [rdx+rcx], al
    inc ecx
    jmp .cp
.cpd:
    mov ecx, esi
.inc1:
    dec ecx
    js .bad
    cmp byte [rdx+rcx], '9'
    je .set0
    inc byte [rdx+rcx]
    jmp .ok
.set0:
    mov byte [rdx+rcx], '0'
    jmp .inc1
.ok:
    mov eax, esi
    ret
.bad:
    xor eax, eax
    ret

; u64toa564(rdi=buf, rax=值) -> rax=长度
u64toa564:
    mov r8, rdi
    test rax, rax
    jnz .nz
    mov byte [r8], '0'
    mov byte [r8+1], 0
    mov eax, 1
    ret
.nz:
    xor r9d, r9d
    mov ecx, 10
.dl:
    xor edx, edx
    div rcx
    add edx, '0'
    mov [r8+r9], dl
    inc r9d
    test rax, rax
    jnz .dl
    xor ecx, ecx
    mov edx, r9d
    dec edx
.rv:
    cmp ecx, edx
    jge .rvd
    mov al, [r8+rcx]
    mov r10b, [r8+rdx]
    mov [r8+rcx], r10b
    mov [r8+rdx], al
    inc ecx
    dec edx
    jmp .rv
.rvd:
    mov eax, r9d
    mov byte [r8+rax], 0
    ret

; try564(rdi=候选串)
try564:
    xor eax, eax
    xor ecx, ecx
.pl:
    movzx edx, byte [rdi+rcx]
    test dl, dl
    jz .pd
    imul rax, rax, 10
    sub edx, '0'
    add rax, rdx
    inc ecx
    jmp .pl
.pd:
    mov rdx, [rel x564]
    cmp rax, rdx
    je .out
    mov rcx, rax
    sub rcx, rdx
    jns .pos
    neg rcx
.pos:
    mov rdx, [rel bd564]
    cmp rcx, rdx
    jb .better
    ja .out
    cmp rax, [rel best564]
    jge .out
.better:
    mov [rel best564], rax
    mov [rel bd564], rcx
.out:
    ret

; nearestPalindromic(rdi = n 字符串) -> rax = 结果串
nearestPalindromic:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov rbx, rdi
    xor eax, eax
    xor ecx, ecx
.pl:
    movzx edx, byte [rbx+rcx]
    test dl, dl
    jz .pd
    imul rax, rax, 10
    sub edx, '0'
    add rax, rdx
    inc ecx
    jmp .pl
.pd:
    mov [rel x564], rax
    mov r12d, ecx
    mov qword [rel best564], -1
    mov rax, 0x7FFFFFFFFFFFFFFF
    mov [rel bd564], rax
    mov eax, r12d
    inc eax
    shr eax, 1
    mov r13d, eax
    lea r14, [rel pre564]
    xor ecx, ecx
.cp:
    cmp ecx, r13d
    jge .cpd
    movzx eax, byte [rbx+rcx]
    mov [r14+rcx], al
    inc ecx
    jmp .cp
.cpd:
    mov byte [r14+rcx], 0
    ; A: 直接镜像前缀
    mov rdi, r14
    mov esi, r13d
    mov edx, r12d
    lea rcx, [rel cand564]
    call mir564
    lea rdi, [rel cand564]
    call try564
    ; B: 前缀减一
    mov rdi, r14
    mov esi, r13d
    lea rdx, [rel tmp564]
    call dec564
    test eax, eax
    jz .noB
    lea rdi, [rel tmp564]
    mov esi, eax
    mov edx, r12d
    lea rcx, [rel cand564]
    call mir564
    lea rdi, [rel cand564]
    call try564
.noB:
    ; C: 前缀加一
    mov rdi, r14
    mov esi, r13d
    lea rdx, [rel tmp564]
    call inc564
    test eax, eax
    jz .noC
    lea rdi, [rel tmp564]
    mov esi, eax
    mov edx, r12d
    lea rcx, [rel cand564]
    call mir564
    lea rdi, [rel cand564]
    call try564
.noC:
    ; D: 1 + (len-1 个 0) + 1
    lea rdi, [rel cand564]
    mov byte [rdi], '1'
    mov ecx, 1
.dz:
    mov eax, r12d
    cmp ecx, eax
    jge .dzd
    mov byte [rdi+rcx], '0'
    inc ecx
    jmp .dz
.dzd:
    mov eax, r12d
    mov byte [rdi+rax], '1'
    mov byte [rdi+rax+1], 0
    call try564
    ; E: len-1 个 9
    cmp r12d, 1
    jle .noE
    lea rdi, [rel cand564]
    xor ecx, ecx
.ez:
    mov eax, r12d
    dec eax
    cmp ecx, eax
    jge .ezd
    mov byte [rdi+rcx], '9'
    inc ecx
    jmp .ez
.ezd:
    mov eax, r12d
    dec eax
    mov byte [rdi+rax], 0
    call try564
.noE:
    mov rax, [rel best564]
    lea rdi, [rel cand564]
    call u64toa564
    mov r15, rax
    lea rdi, [r15+1]
    call malloc wrt ..plt
    mov r14, rax
    mov rdi, rax
    lea rsi, [rel cand564]
    mov rcx, r15
    inc rcx
    rep movsb
    mov rax, r14
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
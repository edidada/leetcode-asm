; LeetCode 966. Vowel Spellchecker
default rel
section .bss
empty966: resb 1
section .text
global spellchecker
extern malloc

; char **spellchecker(char **wordlist, int wordlistSize, char **queries,
;                     int queriesSize, int *returnSize)
spellchecker:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi               ; wordlist
    mov r13d, esi              ; wordlistSize
    mov r14, rdx               ; queries
    mov r15d, ecx              ; queriesSize
    mov [rsp], r8              ; returnSize
    mov eax, r15d
    mov rcx, [rsp]
    mov [rcx], eax
    mov edi, r15d
    shl rdi, 3
    call malloc wrt ..plt
    mov rbx, rax               ; out
    mov dword [rsp+8], 0       ; qi
.qloop:
    mov eax, [rsp+8]
    cmp eax, r15d
    jge .qdone
    mov rdx, [r14 + rax*8]     ; q
    mov [rsp+16], rdx
    mov dword [rsp+24], 0      ; mode
.mloop:
    mov esi, [rsp+24]
    cmp esi, 3
    jge .none
    xor ecx, ecx               ; wi
.wloop:
    cmp ecx, r13d
    jge .mnext
    mov [rsp+32], rcx
    mov rdi, [rsp+16]
    mov rsi, [r12 + rcx*8]
    mov edx, [rsp+24]
    call cmp966
    mov rcx, [rsp+32]
    test eax, eax
    jnz .hit
    inc ecx
    jmp .wloop
.mnext:
    mov esi, [rsp+24]
    inc esi
    mov [rsp+24], esi
    jmp .mloop
.hit:
    mov rdi, [r12 + rcx*8]
    call dup966
    mov ecx, [rsp+8]
    mov [rbx + rcx*8], rax
    jmp .qnext
.none:
    lea rax, [rel empty966]
    mov ecx, [rsp+8]
    mov [rbx + rcx*8], rax
.qnext:
    mov eax, [rsp+8]
    inc eax
    mov [rsp+8], eax
    jmp .qloop
.qdone:
    mov rax, rbx
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; dup966(s) -> 新串
dup966:
    push rbx
    push r12
    mov r12, rdi
    xor ecx, ecx
.len:
    cmp byte [r12+rcx], 0
    je .ld
    inc ecx
    jmp .len
.ld:
    mov ebx, ecx
    lea edi, [rcx+1]
    call malloc wrt ..plt
    mov rdx, rax
    xor ecx, ecx
.cp:
    cmp ecx, ebx
    jge .cpd
    mov dl, [r12+rcx]
    mov [rax+rcx], dl
    inc ecx
    jmp .cp
.cpd:
    mov byte [rax+rbx], 0
    pop r12
    pop rbx
    ret

; fold966(edi = 字符, esi = 模式) -> eax
; 模式 0 原样，1 转小写，2 转小写且元音变 '*'
fold966:
    cmp esi, 0
    je .ident
    mov eax, edi
    cmp al, 'A'
    jb .lowered
    cmp al, 'Z'
    ja .lowered
    add eax, 32
.lowered:
    cmp esi, 2
    jne .fout
    cmp al, 'a'
    je .star
    cmp al, 'e'
    je .star
    cmp al, 'i'
    je .star
    cmp al, 'o'
    je .star
    cmp al, 'u'
    je .star
    jmp .fout
.star:
    mov eax, '*'
.fout:
    ret
.ident:
    mov eax, edi
    ret

; cmp966(a, b, mode) -> 1/0
cmp966:
    push rbx
    push rbp
    push r12
    push r13
    sub rsp, 8
    mov rbx, rdi
    mov r12, rsi
    mov ebp, edx
    xor r13d, r13d
.loop:
    movzx edi, byte [rbx+r13]
    mov esi, ebp
    call fold966
    mov r8d, eax
    movzx edi, byte [r12+r13]
    mov esi, ebp
    call fold966
    cmp eax, r8d
    jne .ne
    test eax, eax
    jz .eq
    inc r13
    jmp .loop
.eq:
    mov eax, 1
    jmp .cout
.ne:
    xor eax, eax
.cout:
    add rsp, 8
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
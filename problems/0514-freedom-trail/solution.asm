; LeetCode 514. Freedom Trail
default rel
section .bss
dp514: resd 105
dp2514: resd 105
section .text
global findRotateSteps
extern strlen

; int findRotateSteps(char *ring, char *key)
; dp[j] = 已经拼出 key 的前缀、且圆环当前停在 ring[j] 的最小步数。
; 每拼一个字符：对所有 ring[j] == 该字符的位置，取 min_i dp[i] + 距离(i,j) + 1（按下按钮）。
findRotateSteps:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    mov r12, rdi                ; ring
    mov r13, rsi                ; key
    mov rdi, r12
    call strlen wrt ..plt
    mov r14d, eax               ; m
    mov rdi, r13
    call strlen wrt ..plt
    mov r15d, eax               ; n
    lea rbx, [rel dp514]
    lea rbp, [rel dp2514]
    mov eax, 0x3f3f3f3f
    xor ecx, ecx
.ini:
    cmp ecx, r14d
    jge .inid
    mov [rbx + rcx*4], eax
    inc ecx
    jmp .ini
.inid:
    mov dword [rbx], 0
    xor r8d, r8d                ; 已处理的 key 下标
.k:
    cmp r8d, r15d
    jge .ans
    movzx r9d, byte [r13 + r8]
    xor r10d, r10d              ; 目标位置 j
.j:
    cmp r10d, r14d
    jge .jd
    movzx eax, byte [r12 + r10]
    cmp eax, r9d
    jne .jn
    mov r11d, 0x3f3f3f3f
    xor edx, edx                ; 出发点 i
.i:
    cmp edx, r14d
    jge .id
    mov eax, [rbx + rdx*4]
    cmp eax, 0x3f3f3f3f
    je .in
    mov esi, edx
    sub esi, r10d
    jns .abs
    neg esi
.abs:
    mov edi, r14d
    sub edi, esi
    cmp edi, esi
    jge .dok
    mov esi, edi
.dok:
    add eax, esi
    inc eax
    cmp eax, r11d
    jge .in
    mov r11d, eax
.in:
    inc edx
    jmp .i
.id:
    mov [rbp + r10*4], r11d
    jmp .jn2
.jn:
    mov dword [rbp + r10*4], 0x3f3f3f3f
.jn2:
    inc r10d
    jmp .j
.jd:
    xor ecx, ecx
.cp:
    cmp ecx, r14d
    jge .cpd
    mov eax, [rbp + rcx*4]
    mov [rbx + rcx*4], eax
    inc ecx
    jmp .cp
.cpd:
    inc r8d
    jmp .k
.ans:
    mov eax, 0x3f3f3f3f
    xor ecx, ecx
.mn:
    cmp ecx, r14d
    jge .mnd
    mov edx, [rbx + rcx*4]
    cmp edx, eax
    jge .mn2
    mov eax, edx
.mn2:
    inc ecx
    jmp .mn
.mnd:
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
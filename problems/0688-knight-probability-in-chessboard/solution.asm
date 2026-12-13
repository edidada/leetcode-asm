; LeetCode 688. Knight Probability in Chessboard
default rel
section .bss
cur688:   resq 625
nxt688:   resq 625
section .rodata
moves688: dd 1, 2, 2, 1, 2, -1, 1, -2, -1, -2, -2, -1, -2, 1, -1, 2
section .text
global knightProbability

; double knightProbability(int n, int k, int row, int column)
; 概率 DP：cur[r*25+c] 表示当前步落在 (r,c) 的概率，每步把 p/8 累加到 8 个合法落点。
knightProbability:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12d, edi
    mov r13d, esi
    lea r14, [rel cur688]
    lea r15, [rel nxt688]
    xor r8d, r8d
.clr:
    cmp r8d, 625
    jge .clrd
    mov qword [r14 + r8*8], 0
    mov qword [r15 + r8*8], 0
    inc r8d
    jmp .clr
.clrd:
    mov rax, 0x3FF0000000000000
    xor r8d, r8d
.o1:
    cmp r8d, r12d
    jge .steps
    xor r9d, r9d
.i1:
    cmp r9d, r12d
    jge .i1d
    mov rcx, r8
    imul rcx, 25
    add rcx, r9
    mov [r14 + rcx*8], rax
    inc r9d
    jmp .i1
.i1d:
    inc r8d
    jmp .o1
.steps:
    test r13d, r13d
    jz .sum
    xor r8d, r8d
.z:
    cmp r8d, 625
    jge .zd
    mov qword [r15 + r8*8], 0
    inc r8d
    jmp .z
.zd:
    xor r8d, r8d
.sr:
    cmp r8d, r12d
    jge .srd
    xor r9d, r9d
.sc:
    cmp r9d, r12d
    jge .scd
    mov rcx, r8
    imul rcx, 25
    add rcx, r9
    movsd xmm0, [r14 + rcx*8]
    xorpd xmm1, xmm1
    ucomisd xmm0, xmm1
    jbe .scn
    mov rax, 0x3FC0000000000000
    movq xmm1, rax
    mulsd xmm0, xmm1
    lea r10, [rel moves688]
    xor r11d, r11d
.mv:
    cmp r11d, 8
    jge .mvd
    mov eax, r8d
    add eax, [r10 + r11*8]
    cmp eax, 0
    jl .mvn
    cmp eax, r12d
    jge .mvn
    mov edx, r9d
    add edx, [r10 + r11*8 + 4]
    cmp edx, 0
    jl .mvn
    cmp edx, r12d
    jge .mvn
    imul eax, eax, 25
    add eax, edx
    movsd xmm2, [r15 + rax*8]
    addsd xmm2, xmm0
    movsd [r15 + rax*8], xmm2
.mvn:
    inc r11d
    jmp .mv
.mvd:
.scn:
    inc r9d
    jmp .sc
.scd:
    inc r8d
    jmp .sr
.srd:
    mov rax, r14
    mov r14, r15
    mov r15, rax
    dec r13d
    jmp .steps
.sum:
    xorpd xmm0, xmm0
    xor r8d, r8d
.s1:
    cmp r8d, r12d
    jge .s1d
    xor r9d, r9d
.s2:
    cmp r9d, r12d
    jge .s2d
    mov rcx, r8
    imul rcx, 25
    add rcx, r9
    addsd xmm0, [r14 + rcx*8]
    inc r9d
    jmp .s2
.s2d:
    inc r8d
    jmp .s1
.s1d:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
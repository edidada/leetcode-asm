; LeetCode 649. Dota2 Senate
default rel
section .bss
rq649: resd 20000
dq649: resd 20000
section .text
global predictPartyVictory

; char *predictPartyVictory(char *senate)
; 两队列存议员下标；下标小者先行动，可禁止对方队首，并把胜者下标 +n 重新入队。
predictPartyVictory:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi
    xor r13d, r13d
.len:
    cmp byte [r12 + r13], 0
    je .len_done
    inc r13d
    jmp .len
.len_done:
    lea rbx, [rel rq649]
    lea rbp, [rel dq649]
    xor r14d, r14d
    xor r15d, r15d
    xor ecx, ecx
.fill:
    cmp ecx, r13d
    jge .fill_done
    mov al, [r12 + rcx]
    cmp al, 'R'
    jne .fill_d
    mov [rbx + r14*4], ecx
    inc r14d
    jmp .fill_next
.fill_d:
    mov [rbp + r15*4], ecx
    inc r15d
.fill_next:
    inc ecx
    jmp .fill
.fill_done:
    xor r8d, r8d
    xor r9d, r9d
    xor r10d, r10d
    xor r11d, r11d
.loop:
    cmp r8d, r14d
    jge .end
    cmp r9d, r15d
    jge .end
    mov eax, [rbx + r8*4]
    mov edx, [rbp + r9*4]
    cmp eax, edx
    jg .d_win
    add eax, r13d
    mov [rbx + r14*4], eax
    inc r14d
    inc r9d
    inc r8d
    jmp .loop
.d_win:
    add edx, r13d
    mov [rbp + r15*4], edx
    inc r15d
    inc r8d
    inc r9d
    jmp .loop
.end:
    cmp r8d, r14d
    jge .dire
    lea rax, [rel msg_r649]
    jmp .ret
.dire:
    lea rax, [rel msg_d649]
.ret:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .rodata
msg_r649: db "Radiant", 0
msg_d649: db "Dire", 0

section .note.GNU-stack noalloc noexec nowrite progbits
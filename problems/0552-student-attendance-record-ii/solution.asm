; LeetCode 552. Student Attendance Record II
default rel
section .bss
cur552: resq 6
nxt552: resq 6
section .text
global checkRecordII

; checkRecordII(edi = n) -> eax
; state index = a*3 + l, a = 已出现 A 的个数(0/1), l = 结尾连续 L 的个数(0/1/2)
checkRecordII:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 48
    mov ebx, edi
    lea r12, [rel cur552]
    lea r13, [rel nxt552]
    xor eax, eax
    mov qword [r12], 0
    mov qword [r12+8], 0
    mov qword [r12+16], 0
    mov qword [r12+24], 0
    mov qword [r12+32], 0
    mov qword [r12+40], 0
    mov qword [r12], 1
    xor r8d, r8d
.loop:
    cmp r8d, ebx
    jge .done
    mov rax, [r12]
    mov [rsp], rax
    mov rax, [r12+8]
    mov [rsp+8], rax
    mov rax, [r12+16]
    mov [rsp+16], rax
    mov rax, [r12+24]
    mov [rsp+24], rax
    mov rax, [r12+32]
    mov [rsp+32], rax
    mov rax, [r12+40]
    mov [rsp+40], rax
    ; nxt0 = cur0+cur1+cur2   (追加 P 且 a 仍为 0)
    mov rax, [rsp]
    add rax, [rsp+8]
    add rax, [rsp+16]
    xor edx, edx
    mov ecx, 1000000007
    div rcx
    mov r9, rdx
    ; nxt1 = cur0
    mov r10, [rsp]
    ; nxt2 = cur1
    mov r11, [rsp+8]
    ; nxt3 = 全和 (追加 A 到 a=0 各态 + 追加 P 到 a=1 各态)
    mov rax, [rsp]
    add rax, [rsp+8]
    add rax, [rsp+16]
    add rax, [rsp+24]
    add rax, [rsp+32]
    add rax, [rsp+40]
    xor edx, edx
    mov ecx, 1000000007
    div rcx
    mov r14, rdx
    ; nxt4 = cur3
    mov r15, [rsp+24]
    ; nxt5 = cur4
    mov rax, [rsp+32]
    mov [r13], r9
    mov [r13+8], r10
    mov [r13+16], r11
    mov [r13+24], r14
    mov [r13+32], r15
    mov [r13+40], rax
    mov rax, r12
    mov r12, r13
    mov r13, rax
    inc r8d
    jmp .loop
.done:
    mov rax, [r12]
    add rax, [r12+8]
    add rax, [r12+16]
    add rax, [r12+24]
    add rax, [r12+32]
    add rax, [r12+40]
    xor edx, edx
    mov ecx, 1000000007
    div rcx
    mov eax, edx
    add rsp, 48
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
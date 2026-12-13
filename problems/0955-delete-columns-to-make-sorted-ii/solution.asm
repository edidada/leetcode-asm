; LeetCode 955. Delete Columns to Make Sorted II
default rel
section .bss
sep955: resb 1005
section .text
global minDeletionSize
extern strlen

; int minDeletionSize(char **strs, int strsSize)
minDeletionSize:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi              ; n
    mov rdi, [r12]
    call strlen wrt ..plt
    mov r14, rax               ; m
    lea r15, [rel sep955]
    xor ecx, ecx
    xor eax, eax
.clr:
    cmp ecx, r13d
    jge .col
    mov [r15 + rcx], al
    inc ecx
    jmp .clr
.col:
    xor ebx, ebx               ; 列
    xor ebp, ebp               ; 答案
.colloop:
    cmp rbx, r14
    jge .done
    ; 先判断该列是否必须删除
    xor ecx, ecx
.need:
    lea eax, [rcx+1]
    cmp eax, r13d
    jge .mark
    cmp byte [r15 + rcx], 0
    jne .nx1
    mov rdi, [r12 + rcx*8]
    movzx eax, byte [rdi + rbx]
    mov rdi, [r12 + rcx*8 + 8]
    movzx edx, byte [rdi + rbx]
    cmp eax, edx
    jg .del
.nx1:
    inc ecx
    jmp .need
.del:
    inc ebp
    jmp .nextcol
.mark:
    xor ecx, ecx
.m2:
    lea eax, [rcx+1]
    cmp eax, r13d
    jge .nextcol
    cmp byte [r15 + rcx], 0
    jne .nx2
    mov rdi, [r12 + rcx*8]
    movzx eax, byte [rdi + rbx]
    mov rdi, [r12 + rcx*8 + 8]
    movzx edx, byte [rdi + rbx]
    cmp eax, edx
    jge .nx2
    mov byte [r15 + rcx], 1
.nx2:
    inc ecx
    jmp .m2
.nextcol:
    inc rbx
    jmp .colloop
.done:
    mov eax, ebp
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

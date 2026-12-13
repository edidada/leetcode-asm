; 0624 数组列表中的最大距离
; int maxDistance(int **arrays, int arraysSize, int *arraysColSize)
default rel
global maxDistance
section .text
maxDistance:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    mov rbp, rsi
    mov r15, rdi
    mov r14, rdx
    mov r8d, 0x7fffffff
    mov r9, -1
    mov r10d, 0x7fffffff
    mov r11d, 0x80000000
    mov r12, -1
    mov r13d, 0x80000000
    xor esi, esi
.loop:
    cmp rsi, rbp
    jae .calc
    mov rax, [r15 + rsi*8]
    mov ecx, [rax]
    cmp ecx, r8d
    jge .nomin
    mov r10d, r8d
    mov r8d, ecx
    mov r9, rsi
    jmp .maxs
.nomin:
    cmp ecx, r10d
    jge .maxs
    mov r10d, ecx
.maxs:
    mov edx, [r14 + rsi*4]
    dec rdx
    mov ecx, [rax + rdx*4]
    cmp ecx, r11d
    jle .nomax
    mov r13d, r11d
    mov r11d, ecx
    mov r12, rsi
    jmp .next
.nomax:
    cmp ecx, r13d
    jle .next
    mov r13d, ecx
.next:
    inc rsi
    jmp .loop
.calc:
    mov eax, r11d
    sub eax, r8d
    cmp r12, r9
    jne .done
    mov ecx, r11d
    sub ecx, r10d
    mov edx, r13d
    sub edx, r8d
    cmp ecx, edx
    jge .useE
    mov eax, edx
    jmp .done
.useE:
    mov eax, ecx
.done:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits
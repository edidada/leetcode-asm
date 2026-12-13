; LeetCode 963. Minimum Area Rectangle II
default rel
section .text
global minAreaFreeRect

; double minAreaFreeRect(int **points, int pointsSize, int *pointsColSize)
; 枚举直角顶点 b 和两个邻点 a、c：向量垂直且叉积非零即构成矩形，面积 = |叉积|。
minAreaFreeRect:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi
    mov r14d, 0x7fffffff
    xor ebx, ebx
.lb:
    cmp ebx, r13d
    jge .done
    xor r15d, r15d
.la:
    cmp r15d, r13d
    jge .la_done
    cmp r15d, ebx
    je .la_next
    xor ecx, ecx
.lc:
    cmp ecx, r13d
    jge .lc_done
    cmp ecx, ebx
    je .lc_next
    cmp ecx, r15d
    je .lc_next
    ; b 点
    mov rax, [r12 + rbx*8]
    mov r8d, [rax]
    mov r9d, [rax + 4]
    ; a 点
    mov rax, [r12 + r15*8]
    mov r10d, [rax]
    mov r11d, [rax + 4]
    ; u = a - b
    sub r10d, r8d
    sub r11d, r9d
    ; c 点
    mov rax, [r12 + rcx*8]
    mov edx, [rax]
    mov esi, [rax + 4]
    sub edx, r8d
    sub esi, r9d
    ; dot = ux*vx + uy*vy
    mov eax, r10d
    imul eax, edx
    mov edi, r11d
    imul edi, esi
    add eax, edi
    test eax, eax
    jnz .lc_next
    ; cross = ux*vy - uy*vx
    mov eax, r10d
    imul eax, esi
    mov edi, r11d
    imul edi, edx
    sub eax, edi
    test eax, eax
    jz .lc_next
    jns .abs_ok
    neg eax
.abs_ok:
    cmp eax, r14d
    jge .lc_next
    mov r14d, eax
.lc_next:
    inc ecx
    jmp .lc
.lc_done:
.la_next:
    inc r15d
    jmp .la
.la_done:
    inc ebx
    jmp .lb
.done:
    cmp r14d, 0x7fffffff
    je .zero
    cvtsi2sd xmm0, r14d
    jmp .out
.zero:
    xorpd xmm0, xmm0
.out:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
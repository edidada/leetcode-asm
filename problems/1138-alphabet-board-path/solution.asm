; LeetCode 1138. Alphabet Board Path
; char* alphabetBoardPath(char* target)
;
; 棋盘 6 行 5 列，字母按行排列。每个目标字符先把目标坐标朝当前坐标靠拢：
; 列往左（L）、行往上（U）、行往下（D）、列往右（R），最后补 '!'。
; 先左后下这个顺序保证经过 'z'（最左下角、右侧全空）时不会越界。

extern malloc

section .text
global alphabetBoardPath
alphabetBoardPath:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    xor     ecx, ecx
.sl:
    cmp     byte [rbx + rcx], 0
    je      .sd
    inc     ecx
    jmp     .sl
.sd:
    mov     r12d, ecx
    lea     rdi, [rcx + rcx*2]
    lea     rdi, [rdi*4 + 8]
    call    malloc wrt ..plt
    mov     r13, rax
    mov     r14, rax
    xor     r15d, r15d
    xor     ebp, ebp
    mov     qword [rsp], 0

.loop:
    mov     ecx, [rsp]
    cmp     ecx, r12d
    jge     .done
    movsxd  rax, ecx
    movzx   eax, byte [rbx + rax]
    sub     eax, 'a'
    xor     edx, edx
    mov     r8d, 5
    div     r8d
    mov     r9d, eax
    mov     r10d, edx

.lu2:
    cmp     ebp, r9d
    jle     .lu
    mov     byte [r14], 'U'
    inc     r14
    dec     ebp
    jmp     .lu2
.lu:
    cmp     r15d, r10d
    jle     .dr
    mov     byte [r14], 'L'
    inc     r14
    dec     r15d
    jmp     .lu
.dr:
    cmp     ebp, r9d
    jge     .dr2
    mov     byte [r14], 'D'
    inc     r14
    inc     ebp
    jmp     .dr
.dr2:
    cmp     r15d, r10d
    jge     .dr3
    mov     byte [r14], 'R'
    inc     r14
    inc     r15d
    jmp     .dr2
.dr3:
    mov     byte [r14], '!'
    inc     r14
    inc     dword [rsp]
    jmp     .loop
.done:
    mov     byte [r14], 0
    mov     rax, r13
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
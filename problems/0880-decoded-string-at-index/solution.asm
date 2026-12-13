; LeetCode 880. Decoded String at Index
default rel
section .bss
res880: resb 2
section .text
global decodeAtIndex

; char *decodeAtIndex(char *s, int k)
decodeAtIndex:
    mov r10d, esi              ; k（1 起）
    ; 第一趟：按 k 饱和计算展开长度
    xor r8, r8                 ; size
    xor r9d, r9d               ; i
.l1:
    movzx eax, byte [rdi + r9]
    test al, al
    jz .p2
    cmp al, '0'
    jb .let1
    cmp al, '9'
    ja .let1
    movzx ecx, al
    sub ecx, '0'
    imul r8, rcx
    mov rcx, 4000000000000000000
    cmp r8, rcx
    jbe .n1
    mov r8, rcx
.n1:
    inc r9
    jmp .l1
.let1:
    inc r8
    inc r9
    jmp .l1
.p2:
    dec r9                     ; 最后一个字符下标
.l2:
    test r9, r9
    js .none
    movzx eax, byte [rdi + r9]
    cmp al, '0'
    jb .letter
    cmp al, '9'
    ja .letter
    ; 数字：size /= d，k = (k-1) % size + 1
    movzx ecx, al
    sub ecx, '0'
    mov rax, r8
    xor edx, edx
    div rcx
    mov r8, rax
    test r8, r8
    jnz .sk
    mov r8, 1
.sk:
    mov rax, r10
    dec rax
    xor edx, edx
    div r8
    mov r10, rdx
    inc r10
    dec r9
    jmp .l2
.letter:
    cmp r10, r8
    jne .nol
    mov [rel res880], al
    mov byte [rel res880+1], 0
    lea rax, [rel res880]
    ret
.nol:
    dec r8
    dec r9
    jmp .l2
.none:
    mov byte [rel res880], 0
    lea rax, [rel res880]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

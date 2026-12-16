; 297. Serialize and Deserialize Binary Tree
; 先序遍历："值," 或 "X,"（空节点），末尾把最后一个逗号改成 '\0'。
; 序列化写进静态缓冲区 buf297，反序列化按同样的先序格式递归建树。
section .text
global serialize
global deserialize

extern calloc

; 把整数写入 buf297 当前位置（内部使用，调用前需要 rbx=buf, r12=&pos）
; 这里用一段连续的 `ser297` 内联逻辑，避免多次寄存器搬运。

; void ser297(struct TreeNode *node, int *pos)
ser297:
    push rbx
    push r12
    push r13
    mov r13, rdi                 ; node
    mov r12, rsi                 ; &pos
    lea rbx, [rel buf297]
    test r13, r13
    jnz .num
    mov eax, [r12]
    mov byte [rbx + rax], 'X'
    mov byte [rbx + rax + 1], ','
    add eax, 2
    mov [r12], eax
    jmp .out

.num:
    mov eax, [r13]               ; val
    xor edi, edi                 ; 负数标记
    test eax, eax
    jge .nn
    neg eax
    mov edi, 1
.nn:
    lea rsi, [rel tmp297]
    xor ecx, ecx                 ; 位数
    mov r8d, 10
    test eax, eax
    jnz .dl
    mov byte [rsi], '0'
    mov ecx, 1
    jmp .dw
.dl:
    cmp eax, 0
    je .dw
    xor edx, edx
    div r8d
    add edx, 48
    mov [rsi + rcx], dl
    inc ecx
    jmp .dl
.dw:
    mov r9d, [r12]               ; pos
    test edi, edi
    jz .nonneg
    mov byte [rbx + r9], '-'
    inc r9d
.nonneg:
    mov r10d, ecx
.dec:
    dec r10d
    js .afternum
    movzx eax, byte [rsi + r10]
    mov [rbx + r9], al
    inc r9d
    jmp .dec
.afternum:
    mov byte [rbx + r9], ','
    inc r9d
    mov [r12], r9d

    mov rdi, [r13 + 8]           ; left
    mov rsi, r12
    call ser297
    mov rdi, [r13 + 16]          ; right
    mov rsi, r12
    call ser297
.out:
    pop r13
    pop r12
    pop rbx
    ret

; char *serialize(struct TreeNode *root)
serialize:
    push rbx
    sub rsp, 16
    mov dword [rsp], 0           ; pos = 0
    mov rsi, rsp
    call ser297
    mov eax, [rsp]
    lea rbx, [rel buf297]
    dec eax
    mov byte [rbx + rax], 0      ; 去掉末尾逗号
    mov rax, rbx
    add rsp, 16
    pop rbx
    ret

; struct TreeNode *de297(char **pp)
de297:
    push rbx
    push r12
    push r13
    mov r12, rdi
    mov rbx, [r12]               ; 当前字符指针
    movzx eax, byte [rbx]
    cmp al, 'X'
    je .null

    xor r8d, r8d                 ; 负数标记
    cmp al, '-'
    jne .dig
    mov r8d, 1
    inc rbx
.dig:
    xor r9d, r9d                 ; 数值
.dloop:
    movzx eax, byte [rbx]
    cmp al, ','
    je .dend
    test al, al
    jz .dend
    imul r9d, r9d, 10
    sub eax, 48
    add r9d, eax
    inc rbx
    jmp .dloop
.dend:
    test r8d, r8d
    jz .pos
    neg r9d
.pos:
    cmp byte [rbx], ','
    jne .nc
    inc rbx
.nc:
    mov [r12], rbx
    mov r13d, r9d                ; 保存节点值
    mov edi, 1
    mov esi, 24
    call calloc wrt ..plt
    mov [rax], r13d
    mov r13, rax                 ; 新节点
    mov rdi, r12
    call de297
    mov [r13 + 8], rax
    mov rdi, r12
    call de297
    mov [r13 + 16], rax
    mov rax, r13
    jmp .out

.null:
    inc rbx
    cmp byte [rbx], ','
    jne .n1
    inc rbx
.n1:
    mov [r12], rbx
    xor eax, eax
.out:
    pop r13
    pop r12
    pop rbx
    ret

; struct TreeNode *deserialize(char *data)
deserialize:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov [rsp], rdi               ; 保存当前指针
    mov rdi, rsp                 ; &p
    call de297
    add rsp, 16
    pop rbp
    ret

section .bss
buf297: resb 200000
tmp297: resb 32

section .note.GNU-stack noalloc noexec nowrite progbits
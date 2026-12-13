; LeetCode 959. Regions Cut By Slashes
; 2n x 2n 像素网格 + 4 邻域 BFS 统计连通块
default rel
section .bss
blk959: resb 3700
seen959: resb 3700
stk959: resd 15000
section .text
global regionsBySlashes

; int regionsBySlashes(char **grid, int gridSize)
regionsBySlashes:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi              ; n
    lea eax, [r13 + r13]       ; W = 2n
    mov r14d, eax
    imul eax, eax              ; W*W
    mov r15d, eax              ; 像素总数
    ; 清零 blk/seen
    lea rdi, [rel blk959]
    xor eax, eax
    mov ecx, 3700
    rep stosb
    lea rdi, [rel seen959]
    mov ecx, 3700
    rep stosb
    ; 标记阻挡
    xor ebx, ebx               ; r
.row:
    cmp ebx, r13d
    jge .bfs
    xor ebp, ebp               ; c
.col:
    cmp ebp, r13d
    jge .rownext
    mov rdi, [r12 + rbx*8]
    movzx eax, byte [rdi + rbp]
    cmp al, '/'
    je .slash
    cmp al, 92                 ; '\\'
    je .bslash
    jmp .cnext
.slash:
    ; '/' 阻挡 右上(2r,2c+1) 与 左下(2r+1,2c)
    lea ecx, [rbx + rbx]
    imul ecx, r14d
    lea edx, [rbp + rbp]
    add ecx, edx               ; 2r*W+2c
    lea r8, [rel blk959]
    inc ecx
    mov byte [r8 + rcx], 1
    add ecx, r14d
    dec ecx
    mov byte [r8 + rcx], 1
    jmp .cnext
.bslash:
    lea ecx, [rbx + rbx]
    imul ecx, r14d
    lea edx, [rbp + rbp]
    add ecx, edx
    lea r8, [rel blk959]
    mov byte [r8 + rcx], 1
    add ecx, r14d
    inc ecx
    mov byte [r8 + rcx], 1
.cnext:
    inc ebp
    jmp .col
.rownext:
    inc ebx
    jmp .row
.bfs:
    xor r9d, r9d               ; 连通块数
    xor ebx, ebx               ; 起点扫描
.scan:
    cmp ebx, r15d
    jge .done
    lea r8, [rel seen959]
    cmp byte [r8 + rbx], 0
    jne .snext
    lea r8, [rel blk959]
    cmp byte [r8 + rbx], 0
    jne .snext
    inc r9d
    ; 入栈
    lea r8, [rel stk959]
    mov [r8], ebx
    mov ecx, 1                 ; top
.pop:
    test ecx, ecx
    jz .snext
    dec ecx
    lea r8, [rel stk959]
    mov ebp, [r8 + rcx*4]      ; 当前像素
    lea r10, [rel seen959]
    cmp byte [r10 + rbp], 0
    jne .pop
    mov byte [r10 + rbp], 1
    ; 四邻居：上 -W、下 +W、左 -1、右 +1（需同列/行边界）
    ; 左
    mov eax, ebp
    mov edi, eax
    xor edx, edx
    div r14d                   ; eax=行, edx=列
    mov r11d, eax              ; 行
    ; 上
    test r11d, r11d
    jz .no_up
    mov eax, ebp
    sub eax, r14d
    call push959
.no_up:
    ; 下
    lea eax, [r11 + 1]
    cmp eax, r14d
    jge .no_dn
    mov eax, ebp
    add eax, r14d
    call push959
.no_dn:
    ; 左
    test edx, edx
    jz .no_lf
    mov eax, ebp
    dec eax
    call push959
.no_lf:
    ; 右
    lea eax, [rdx + 1]
    cmp eax, r14d
    jge .no_rt
    mov eax, ebp
    inc eax
    call push959
.no_rt:
    jmp .pop
.snext:
    inc ebx
    jmp .scan
.done:
    mov eax, r9d
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

; 把 eax 像素入栈（若未访问且未阻挡），ecx 为栈顶计数
push959:
    lea r8, [rel seen959]
    cmp byte [r8 + rax], 0
    jne .ret
    lea r8, [rel blk959]
    cmp byte [r8 + rax], 0
    jne .ret
    lea r8, [rel stk959]
    mov [r8 + rcx*4], eax
    inc ecx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

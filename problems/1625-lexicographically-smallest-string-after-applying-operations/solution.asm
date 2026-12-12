; LeetCode 1625. Lexicographically Smallest String After Applying Operations
; char* findLexSmallestString(char* s, int a, int b)
;
; BFS 枚举所有可达字符串（状态数不超过 n*10），取字典序最小。

section .bss
buf25:  resb 104*1100
q25:    resd 1100
tmp25:  resb 128

section .text
global findLexSmallestString
findLexSmallestString:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp

    mov     r12, rdi                 ; s
    mov     r13d, esi                ; a
    mov     r14d, edx                ; b
    ; n = strlen(s)
    xor     ecx, ecx
.st:
    movsxd  rax, ecx
    cmp     byte [r12 + rax], 0
    je      .std
    inc     ecx
    jmp     .st
.std:
    mov     r15d, ecx                ; n
    ; 拷贝首字符串
    lea     rbx, [rel buf25]
    xor     edx, edx
.cp:
    cmp     edx, r15d
    jg      .cpd
    movsxd  rax, edx
    movzx   ecx, byte [r12 + rax]
    mov     [rbx + rax], cl
    inc     edx
    jmp     .cp
.cpd:
    lea     r8, [rel q25]
    mov     dword [r8], 0
    mov     ebp, 1                   ; 队尾（下一个空位）
    xor     r9d, r9d                 ; 队头
    mov     r10d, 1                  ; 已存状态数
.bfs:
    cmp     r9d, ebp
    jge     .bfsd
    ; 当前状态地址
    mov     eax, r9d
    imul    eax, eax, 104
    lea     r11, [rbx + rax]
    inc     r9d

    ; 旋转：新 p 位取旧 (p - b + n) mod n
    lea     rdi, [rel tmp25]
    xor     ecx, ecx
.rot:
    cmp     ecx, r15d
    jge     .rotd
    mov     eax, ecx
    sub     eax, r14d
    add     eax, r15d
.rn:
    cmp     eax, r15d
    jl      .rn2
    sub     eax, r15d
    jmp     .rn
.rn2:
    cmp     eax, 0
    jge     .rn3
    add     eax, r15d
.rn3:
    cdqe
    movzx   edx, byte [r11 + rax]
    movsxd  rax, ecx
    mov     [rdi + rax], dl
    inc     ecx
    jmp     .rot
.rotd:
    movsxd  rax, r15d
    mov     byte [rdi + rax], 0
    call    push25
    ; 加 a 到奇数位
    lea     rdi, [rel tmp25]
    xor     ecx, ecx
.addl:
    cmp     ecx, r15d
    jge     .addd
    movsxd  rax, ecx
    movzx   edx, byte [r11 + rax]
    test    ecx, 1
    jz      .put
    sub     edx, '0'
    add     edx, r13d
.mod10:
    cmp     edx, 10
    jl      .modd
    sub     edx, 10
    jmp     .mod10
.modd:
    add     edx, '0'
.put:
    mov     [rdi + rax], dl
    inc     ecx
    jmp     .addl
.addd:
    movsxd  rax, r15d
    mov     byte [rdi + rax], 0
    call    push25
    jmp     .bfs
.bfsd:
    ; 取字典序最小
    xor     r9d, r9d                 ; 最优下标
    mov     ecx, 1
.min:
    cmp     ecx, ebp
    jge     .mind
    ; 比较 buf[ecx] < buf[r9]
    mov     eax, ecx
    imul    eax, eax, 104
    lea     r11, [rbx + rax]
    mov     eax, r9d
    imul    eax, eax, 104
    lea     rdi, [rbx + rax]
    xor     edx, edx
.cmp:
    movsxd  rax, edx
    movzx   r8d, byte [r11 + rax]
    movzx   eax, byte [rdi + rax]
    cmp     r8d, eax
    jb      .take
    ja      .cmpn
    test    r8d, r8d
    jz      .cmpn
    inc     edx
    jmp     .cmp
.take:
    mov     r9d, ecx
.cmpn:
    inc     ecx
    jmp     .min
.mind:
    mov     eax, r9d
    imul    eax, eax, 104
    lea     rax, [rbx + rax]
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; rdi 指向候选串（已含结尾 0）；若新串则入队
; 依赖：rbx=buf 基址，ebp=队尾，r10d=状态数，r15d=n
push25:
    push    rcx
    push    rdx
    push    rsi
    push    r8
    push    r9
    xor     ecx, ecx
.scan:
    cmp     ecx, r10d
    jge     .new
    mov     eax, ecx
    imul    eax, eax, 104
    lea     rsi, [rbx + rax]
    xor     edx, edx
.eq:
    movsxd  rax, edx
    movzx   r8d, byte [rsi + rax]
    movzx   r9d, byte [rdi + rax]
    cmp     r8d, r9d
    jne     .neq
    test    r8d, r8d
    jz      .found
    inc     edx
    jmp     .eq
.neq:
    inc     ecx
    jmp     .scan
.found:
    pop     r9
    pop     r8
    pop     rsi
    pop     rdx
    pop     rcx
    ret
.new:
    cmp     r10d, 1050
    jge     .found
    mov     eax, ebp
    imul    eax, eax, 104
    lea     rsi, [rbx + rax]
    xor     edx, edx
.cpy:
    movsxd  rax, edx
    movzx   r8d, byte [rdi + rax]
    mov     [rsi + rax], r8b
    test    r8d, r8d
    jz      .cpyd
    inc     edx
    jmp     .cpy
.cpyd:
    lea     r8, [rel q25]
    movsxd  rax, ebp
    mov     [r8 + rax*4], eax
    inc     ebp
    inc     r10d
    jmp     .found

section .note.GNU-stack noalloc noexec nowrite progbits

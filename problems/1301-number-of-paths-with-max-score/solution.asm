; LeetCode 1301. Number of Paths with Max Score
; int* pathsWithMaxScore(char** board, int boardSize, int* returnSize)
;
; 从右下角 S 往左上 E 做 DP：
; score[i][j] = 到 (0,0) 的最大得分，ways[i][j] = 取到该得分的方案数。
; 来源只有 (i+1,j)、(i,j+1)、(i+1,j+1) 三个。

%define MOD 1000000007

; 候选格下标在 eax，累加进 r9d(best) / r10d(ways)
%macro CONSID 0
    movsxd  rdx, eax
    mov     r11d, [r14 + rdx*4]
    cmp     r11d, -1
    je      %%skip
    cmp     r11d, r9d
    jl      %%skip
    jg      %%new
    mov     eax, [r15 + rdx*4]
    add     r10d, eax
    cmp     r10d, MOD
    jl      %%skip
    sub     r10d, MOD
    jmp     %%skip
%%new:
    mov     r9d, r11d
    mov     r10d, [r15 + rdx*4]
%%skip:
%endmacro

section .bss
align 16
sc01:  resd 10201
wy01:  resd 10201
out01: resd 2

section .text
global pathsWithMaxScore
pathsWithMaxScore:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi                 ; rows
    mov     [rsp+24], rdx             ; returnSize
    mov     rax, [rbx]
    xor     r13d, r13d
.sl:
    cmp     byte [rax + r13], 0
    je      .sd
    inc     r13d
    jmp     .sl
.sd:
    lea     rdi, [rel sc01]
    mov     ecx, 10201
    mov     eax, -1
    rep stosd
    lea     rdi, [rel wy01]
    mov     ecx, 10201
    xor     eax, eax
    rep stosd

    lea     r14, [rel sc01]
    lea     r15, [rel wy01]

    mov     eax, r12d
    dec     eax
    imul    eax, r13d
    add     eax, r13d
    dec     eax                       ; (rows-1)*cols + (cols-1)
    movsxd  rax, eax
    mov     dword [r14 + rax*4], 0
    mov     dword [r15 + rax*4], 1

    mov     ecx, r12d
    dec     ecx                       ; i
.li:
    test    ecx, ecx
    js      .done
    mov     r8d, r13d
    dec     r8d                       ; j
.lj:
    test    r8d, r8d
    js      .lin
    mov     eax, r12d
    dec     eax
    cmp     ecx, eax
    jne     .chk
    mov     eax, r13d
    dec     eax
    cmp     r8d, eax
    je      .ljn
.chk:
    mov     rax, [rbx + rcx*8]
    movzx   edx, byte [rax + r8]
    cmp     dl, 'X'
    je      .ljn
    mov     [rsp+16], edx
    mov     r11d, ecx
    imul    r11d, r13d
    add     r11d, r8d                 ; base
    mov     [rsp], r11d
    mov     r9d, -1
    xor     r10d, r10d
    ; 右 (i, j+1)
    lea     eax, [r8d + 1]
    cmp     eax, r13d
    jge     .nr
    mov     eax, r11d
    inc     eax
    CONSID
.nr:
    ; 下 (i+1, j)
    mov     eax, ecx
    inc     eax
    cmp     eax, r12d
    jge     .nd
    mov     eax, r11d
    add     eax, r13d
    CONSID
    ; 右下 (i+1, j+1)
    lea     eax, [r8d + 1]
    cmp     eax, r13d
    jge     .nd
    mov     eax, r11d
    add     eax, r13d
    inc     eax
    CONSID
.nd:
    test    r9d, r9d
    js      .ljn
    mov     edx, [rsp+16]
    cmp     dl, '1'
    jb      .nod
    cmp     dl, '9'
    ja      .nod
    sub     edx, '0'
    add     r9d, edx
.nod:
    mov     r11d, [rsp]
    movsxd  r11, r11d
    mov     [r14 + r11*4], r9d
    mov     [r15 + r11*4], r10d
.ljn:
    dec     r8d
    jmp     .lj
.lin:
    dec     ecx
    jmp     .li

.done:
    lea     rax, [rel out01]
    mov     dword [rax], 0
    mov     dword [rax+4], 0
    mov     rcx, [rsp+24]
    mov     dword [rcx], 2
    mov     ecx, [r14]
    test    ecx, ecx
    js      .ret
    mov     [rax], ecx
    mov     ecx, [r15]
    mov     [rax+4], ecx
.ret:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
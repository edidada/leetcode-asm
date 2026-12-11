; LeetCode 1915. Number of Wonderful Substrings
; long long wonderfulSubstrings(char* word)
;
; 前缀奇偶掩码 + 计数：统计与当前掩码相同、以及只差一位的前缀。

section .bss
cnt15: resq 1024

section .text
global wonderfulSubstrings
wonderfulSubstrings:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    lea     rbx, [rel cnt15]
    xor     ecx, ecx
.clr:
    cmp     ecx, 1024
    jge     .clrd
    movsxd  rax, ecx
    mov     qword [rbx + rax*8], 0
    inc     ecx
    jmp     .clr
.clrd:
    mov     qword [rbx], 1           ; 空前缀掩码 0
    xor     r12d, r12d               ; 当前掩码
    xor     r13, r13                 ; 答案
    mov     r14, rdi                 ; 字符串游标
.loop:
    movzx   edx, byte [r14]
    test    edx, edx
    jz      .done
    inc     r14
    sub     edx, 'a'
    mov     eax, 1
    mov     ecx, edx
    shl     eax, cl
    xor     r12d, eax                ; 更新掩码
    ; 同掩码
    movsxd  rax, r12d
    add     r13, [rbx + rax*8]
    ; 只差一位
    xor     r15d, r15d
.b:
    cmp     r15d, 10
    jge     .bd
    mov     eax, 1
    mov     ecx, r15d
    shl     eax, cl
    xor     eax, r12d
    cdqe
    add     r13, [rbx + rax*8]
    inc     r15d
    jmp     .b
.bd:
    movsxd  rax, r12d
    inc     qword [rbx + rax*8]
    jmp     .loop
.done:
    mov     rax, r13
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

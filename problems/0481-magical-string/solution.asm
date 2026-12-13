; LeetCode 481. Magical String
; int magicalString(int n)
; 按自描述规则构造序列，再统计前 n 位里 1 的个数。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global magicalString
magicalString:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    cmp     r12d, 1
    jle     .one
    lea     r13, [rel s481]
    mov     byte [r13], 1
    mov     r14d, 1                 ; 已生成长度
    xor     r15d, r15d              ; 读取计数位置
    mov     ebp, 2                  ; 下一个要写的值
.build:
    cmp     r14d, r12d
    jge     .count
    movzx   ecx, byte [r13 + r15]
    inc     r15d
.fill:
    test    ecx, ecx
    jz      .filled
    cmp     r14d, r12d
    jge     .filled
    mov     [r13 + r14], bpl
    inc     r14d
    dec     ecx
    jmp     .fill
.filled:
    cmp     ebp, 1
    je      .set2
    mov     ebp, 1
    jmp     .build
.set2:
    mov     ebp, 2
    jmp     .build
.count:
    xor     eax, eax
    xor     ebx, ebx
.cnt:
    cmp     ebx, r12d
    jge     .ret
    cmp     byte [r13 + rbx], 1
    jne     .cnext
    inc     eax
.cnext:
    inc     ebx
    jmp     .cnt
.one:
    mov     eax, 1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
s481: resb 100002

section .note.GNU-stack noalloc noexec nowrite progbits
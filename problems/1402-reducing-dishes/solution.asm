; LeetCode 1402. Reducing Dishes
; int maxSatisfaction(int* satisfaction, int satisfactionSize)
;
; 升序排序后从大到小累加：维护后缀和 s 与累计值 acc，
; 每一步 acc += s，取历史最大值（等价于枚举「取末尾 k 个」）。

extern qsort

section .text
cmp2:
    mov     eax, [rdi]
    sub     eax, [rsi]
    ret

global maxSatisfaction
maxSatisfaction:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi

    mov     rdi, rbx
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp2]
    call    qsort wrt ..plt

    xor     r13d, r13d                ; 后缀和
    xor     r14d, r14d                ; 累计
    xor     r15d, r15d                ; 答案
    mov     ecx, r12d
    dec     ecx
.l:
    test    ecx, ecx
    js      .fin
    movsxd  rax, ecx
    add     r13d, [rbx + rax*4]
    add     r14d, r13d
    cmp     r14d, r15d
    jle     .n
    mov     r15d, r14d
.n:
    dec     ecx
    jmp     .l
.fin:
    mov     eax, r15d
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

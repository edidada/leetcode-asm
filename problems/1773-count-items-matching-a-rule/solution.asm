; LeetCode 1773. Count Items Matching a Rule
; int countMatches(char ***items, int itemsSize, int *itemsColSize, char *ruleKey, char *ruleValue)
; 先按 ruleKey 定位列（type=0, color=1, name=2），再统计该列与 ruleValue 相同的条目数。
;
; System V AMD64 ABI: rdi = items, esi = n, rdx = colSize, rcx = ruleKey, r8 = ruleValue

default rel

section .rodata
k_type:  db "type", 0
k_color: db "color", 0

section .text
global countMatches
countMatches:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; items
    mov     r13d, esi               ; n
    mov     r15, r8                 ; ruleValue
    ; 判定列下标
    mov     rsi, rcx                ; ruleKey
    mov     r14d, 2                 ; 默认 name
    xor     ecx, ecx
    lea     rbx, [rel k_type]
.cmp_type:
    movzx   eax, byte [rsi + rcx]
    movzx   edx, byte [rbx + rcx]
    cmp     eax, edx
    jne     .try_color
    test    eax, eax
    jz      .is_type
    inc     ecx
    jmp     .cmp_type
.is_type:
    xor     r14d, r14d
    jmp     .scaninit
.try_color:
    lea     rbx, [rel k_color]
    xor     ecx, ecx
.cmp_color:
    movzx   eax, byte [rsi + rcx]
    movzx   edx, byte [rbx + rcx]
    cmp     eax, edx
    jne     .scaninit
    test    eax, eax
    jz      .is_color
    inc     ecx
    jmp     .cmp_color
.is_color:
    mov     r14d, 1

.scaninit:
    xor     r8d, r8d                ; 命中数
    xor     ecx, ecx
.scan:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    mov     rbx, [r12 + rax*8]      ; items[i]
    movsxd  rax, r14d
    mov     rsi, [rbx + rax*8]      ; 目标列字符串
    xor     edx, edx
.cmpv:
    movzx   eax, byte [rsi + rdx]
    movzx   r9d, byte [r15 + rdx]
    cmp     eax, r9d
    jne     .nextitem
    test    eax, eax
    jz      .match
    inc     edx
    jmp     .cmpv
.match:
    inc     r8d
.nextitem:
    inc     ecx
    jmp     .scan
.done:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
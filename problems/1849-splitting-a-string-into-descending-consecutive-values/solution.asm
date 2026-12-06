; LeetCode 1849. Splitting a String Into Descending Consecutive Values
; bool splitString(char *s)
; 回溯枚举第一个数的结束位置，之后每一段都必须等于前一段的值减 1。
; 使用 64 位无符号整数解析，超出范围或值不再变小时剪枝。
;
; System V AMD64 ABI: rdi = s, 返回值 al

default rel

section .text
global splitString
splitString:
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .have
    inc     ecx
    jmp     .len
.have:
    mov     r8d, ecx                ; 字符串长度
    xor     esi, esi                ; start = 0
    mov     rdx, -1                 ; prev 哨兵（无符号最大值）
    xor     ecx, ecx                ; depth = 0
    jmp     dfs

; int dfs(char *s, int start, unsigned long prev, int depth, int len)
dfs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; s
    mov     r13d, esi               ; start
    mov     r14, rdx                ; prev
    mov     r15d, ecx               ; depth
    mov     ebx, r8d                ; len

    mov     r9d, r13d               ; 当前段结束下标
    xor     r10, r10                ; 当前段数值
    cmp     r9d, ebx
    jge     .false

.val_loop:
    cmp     r9d, ebx
    jge     .false
    movzx   eax, byte [r12 + r9]
    sub     eax, '0'
    mov     rcx, 0x1999999999999998
    cmp     r10, rcx
    ja      .false                  ; 溢出，继续延长只会更大
    imul    r10, r10, 10
    add     r10, rax

    ; 第一段无约束；后续每一段必须恰好等于 prev - 1
    test    r15d, r15d
    jz      .constraint_ok
    mov     rcx, r14
    dec     rcx                     ; prev - 1
    cmp     r10, rcx
    jb      .try_longer             ; 还太小，继续延长
    ja      .false                  ; 已超过，延长只会更大
.constraint_ok:
    lea     eax, [r9 + 1]
    cmp     eax, ebx
    jne     .recurse
    test    r15d, r15d
    jz      .false                  ; 至少要拆成两段
    mov     eax, 1
    jmp     .ret

.try_longer:
    inc     r9d
    jmp     .val_loop
.recurse:
    push    r9
    push    r10
    mov     rdi, r12
    lea     esi, [r9 + 1]
    mov     rdx, r10
    lea     ecx, [r15 + 1]
    mov     r8d, ebx
    call    dfs
    pop     r10
    pop     r9
    test    eax, eax
    jnz     .true
    inc     r9d
    jmp     .val_loop

.false:
    xor     eax, eax
    jmp     .ret
.true:
    mov     eax, 1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

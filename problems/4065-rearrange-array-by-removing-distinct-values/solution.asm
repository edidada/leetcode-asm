; LeetCode 4065. Rearrange Array by Removing Distinct Values
; int *rearrangeArray(int *nums, int numsSize, int *returnSize)
; 第 r 轮输出的就是"出现次数 >= r"的所有不同值（升序）。先排序计数，再按轮次拼接。
;
; System V AMD64 ABI: rdi = nums, esi = n, rdx = returnSize

default rel

section .bss
align 8
ra_buf:     resd 100005
ra_val:     resd 100005
ra_cnt:     resd 100005
ra_out:     resd 100005

section .text
global rearrangeArray
rearrangeArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, esi               ; n
    mov     r13, rdx                ; returnSize
    lea     rbx, [rel ra_buf]
    ; 复制
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .sortinit
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .copy

.sortinit:
    ; 插入排序
    mov     ecx, 1
.outer:
    cmp     ecx, r12d
    jge     .compress
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     r8d, ecx
.shift:
    test    r8d, r8d
    jz      .place
    mov     eax, r8d
    dec     eax
    movsxd  r9, eax
    mov     r10d, [rbx + r9*4]
    cmp     r10d, edx
    jle     .place
    movsxd  r9, r8d
    mov     [rbx + r9*4], r10d
    dec     r8d
    jmp     .shift
.place:
    movsxd  r9, r8d
    mov     [rbx + r9*4], edx
    inc     ecx
    jmp     .outer

.compress:
    lea     rbp, [rel ra_val]
    lea     r14, [rel ra_cnt]
    xor     r15d, r15d              ; 不同值个数
    xor     ecx, ecx
.cloop:
    cmp     ecx, r12d
    jge     .emitinit
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    test    r15d, r15d
    jz      .newval
    mov     eax, r15d
    dec     eax
    movsxd  rax, eax
    cmp     edx, [rbp + rax*4]
    jne     .newval
    inc     dword [r14 + rax*4]
    jmp     .nextc
.newval:
    movsxd  rax, r15d
    mov     [rbp + rax*4], edx
    mov     dword [r14 + rax*4], 1
    inc     r15d
.nextc:
    inc     ecx
    jmp     .cloop

.emitinit:
    ; 最大次数
    xor     r8d, r8d
    xor     ecx, ecx
.maxc:
    cmp     ecx, r15d
    jge     .roundinit
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    cmp     edx, r8d
    jle     .maxnext
    mov     r8d, edx
.maxnext:
    inc     ecx
    jmp     .maxc

.roundinit:
    lea     r9, [rel ra_out]
    xor     r10d, r10d              ; 输出长度
    mov     ecx, 1                  ; 轮次 r
.round:
    cmp     ecx, r8d
    jg      .done
    xor     edx, edx                ; 值下标
.vloop:
    cmp     edx, r15d
    jge     .nextround
    movsxd  rax, edx
    cmp     [r14 + rax*4], ecx
    jl      .vnext
    mov     r11d, [rbp + rax*4]
    movsxd  rax, r10d
    mov     [r9 + rax*4], r11d
    inc     r10d
.vnext:
    inc     edx
    jmp     .vloop
.nextround:
    inc     ecx
    jmp     .round

.done:
    mov     [r13], r10d
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
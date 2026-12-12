; LeetCode 1310. XOR Queries of a Subarray
; int* xorQueries(int* arr, int arrSize, int** queries, int queriesSize,
;                 int* queriesColSize, int* returnSize)
;
; 前缀异或：pre[0]=0, pre[i+1]=pre[i]^arr[i]，则区间 [l,r] 的异或和为 pre[r+1]^pre[l]。

extern malloc

section .bss
align 16
pre10: resd 30001

section .text
global xorQueries
xorQueries:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    mov     [rsp], rdx                ; queries
    mov     r13d, ecx                 ; queriesSize
    mov     [rsp+8], r9               ; returnSize

    lea     r11, [rel pre10]
    mov     dword [r11], 0
    xor     ecx, ecx
.px:
    cmp     ecx, r12d
    jge     .mk
    mov     eax, [rbx + rcx*4]
    mov     edx, [r11 + rcx*4]
    xor     eax, edx
    mov     [r11 + rcx*4 + 4], eax
    inc     ecx
    jmp     .px

.mk:
    mov     edi, r13d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     r14, rax
    mov     rdx, [rsp+8]
    mov     [rdx], r13d

    xor     r15d, r15d
.ql:
    cmp     r15d, r13d
    jge     .done
    mov     rdx, [rsp]
    mov     rax, [rdx + r15*8]
    mov     ecx, [rax]
    mov     edx, [rax+4]
    lea     r11, [rel pre10]
    mov     eax, [r11 + rdx*4 + 4]
    mov     r8d, [r11 + rcx*4]
    xor     eax, r8d
    mov     [r14 + r15*4], eax
    inc     r15d
    jmp     .ql
.done:
    mov     rax, r14
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
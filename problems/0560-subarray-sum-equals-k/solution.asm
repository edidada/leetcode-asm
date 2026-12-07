; LeetCode 560. Subarray Sum Equals K
; int subarraySum(int *nums, int n, int k)
; 前缀和 + 哈希计数。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = k

default rel

section .bss
align 16
ss_keys:
    resd 524288
ss_cnt:
    resd 524288
ss_used:
    resb 524288

section .text
global subarraySum
subarraySum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    lea     r15, [rel ss_used]
    lea     rbp, [rel ss_keys]
    lea     rbx, [rel ss_cnt]
    mov     rdi, r15
    xor     eax, eax
    mov     ecx, 524288
    rep stosb
    xor     r8d, r8d
    mov     r9d, 524287
    xor     r10d, r10d
    xor     r11d, r11d
    mov     rdi, 0
.insert_zero:
    mov     eax, 0
    mov     r10d, eax
.probe0:
    cmp     byte [r15 + r10], 0
    je      .ins0
    inc     r10d
    and     r10d, r9d
    jmp     .probe0
.ins0:
    mov     byte [r15 + r10], 1
    mov     dword [rbp + r10 * 4], 0
    mov     dword [rbx + r10 * 4], 1
    xor     ecx, ecx
    xor     edx, edx
.loop:
    cmp     ecx, r13d
    jge     .done
    mov     eax, dword [r12 + rcx * 4]
    add     edx, eax
    mov     eax, edx
    sub     eax, r14d
    mov     r8d, eax
    mov     r11d, 2654435761
    imul    eax, r11d
    shr     eax, 13
    mov     r10d, eax
.lookup:
    cmp     byte [r15 + r10], 0
    je      .missing
    cmp     dword [rbp + r10 * 4], r8d
    je      .hit
    inc     r10d
    and     r10d, r9d
    jmp     .lookup
.hit:
    mov     eax, dword [rbx + r10 * 4]
    add     rdi, rax
.missing:
    mov     eax, edx
    mov     r11d, 2654435761
    imul    eax, r11d
    shr     eax, 13
    mov     r10d, eax
.probe_ins:
    cmp     byte [r15 + r10], 0
    je      .ins
    cmp     dword [rbp + r10 * 4], edx
    je      .inc
    inc     r10d
    and     r10d, r9d
    jmp     .probe_ins
.inc:
    inc     dword [rbx + r10 * 4]
    jmp     .next
.ins:
    mov     byte [r15 + r10], 1
    mov     dword [rbp + r10 * 4], edx
    mov     dword [rbx + r10 * 4], 1
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     rax, rdi
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

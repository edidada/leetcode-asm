; LeetCode 1461. Check If a String Contains All Binary Codes of Size K
; bool hasAllCodes(char *s, int k)
; 统计所有长度为 k 的子串对应的二进制值并去重，最终应恰好有 2^k 个不同值。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 al

default rel

section .bss
align 1
all_codes_table:
    resb 1048576

section .text
global hasAllCodes
hasAllCodes:
    push    rbx
    push    r12
    push    r13

    xor     r9d, r9d
.strlen:
    cmp     byte [rdi + r9], 0
    je      .have_len
    inc     r9d
    jmp     .strlen

.have_len:
    cmp     esi, 1
    jl      .false
    cmp     esi, 20
    jg      .false
    cmp     esi, r9d
    jg      .false

    mov     ecx, esi
    mov     r8d, 1
    shl     r8d, cl                 ; need = 2^k

    mov     ebx, r9d
    sub     ebx, esi
    inc     ebx                     ; windows = n - k + 1
    cmp     r8d, ebx
    jg      .false

    lea     r10, [rel all_codes_table]
    xor     ecx, ecx
.zero:
    cmp     ecx, r8d
    jge     .scan_setup
    mov     byte [r10 + rcx], 0
    inc     ecx
    jmp     .zero

.scan_setup:
    xor     r11d, r11d              ; 不同子串数量
    xor     eax, eax                ; i
.outer:
    cmp     eax, ebx
    jge     .check
    lea     r13, [rdi + rax]
    xor     edx, edx                ; 窗口二进制值
    xor     ecx, ecx                ; j
.inner:
    cmp     ecx, esi
    jge     .store
    shl     edx, 1
    movzx   r12d, byte [r13 + rcx]
    sub     r12d, '0'
    add     edx, r12d
    inc     ecx
    jmp     .inner
.store:
    cmp     byte [r10 + rdx], 0
    jne     .next
    mov     byte [r10 + rdx], 1
    inc     r11d
.next:
    inc     eax
    jmp     .outer

.check:
    xor     eax, eax
    cmp     r11d, r8d
    sete    al
    jmp     .ret
.false:
    xor     eax, eax
.ret:
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

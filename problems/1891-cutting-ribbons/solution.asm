; LeetCode 1891. Cutting Ribbons
; int maxLength(int *ribbons, int ribbonsSize, int k)
; 二分答案长度 L：统计每条丝带能切出的长度为 L 的段数，总数 >= k 则可行。
; 在所有可行长度中取最大值；长度 1 也不可行时返回 0。
;
; System V AMD64 ABI: rdi = ribbons, esi = ribbonsSize, edx = k, 返回值 eax

default rel

section .text
global maxLength
maxLength:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx               ; k

    xor     r8d, r8d                ; 最大丝带长度
    xor     ecx, ecx
.max_loop:
    cmp     ecx, r13d
    jge     .max_done
    mov     eax, dword [r12 + rcx*4]
    cmp     eax, r8d
    jle     .max_next
    mov     r8d, eax
.max_next:
    inc     ecx
    jmp     .max_loop
.max_done:

    mov     r9d, 1                  ; lo
    mov     r10d, r8d               ; hi
    xor     r11d, r11d              ; ans
.bs:
    cmp     r9d, r10d
    jg      .done
    lea     eax, [r9 + r10]
    shr     eax, 1
    mov     ebx, eax                ; mid

    xor     r15, r15                ; 切出的段数
    xor     ecx, ecx
.count:
    cmp     ecx, r13d
    jge     .count_done
    mov     eax, dword [r12 + rcx*4]
    xor     edx, edx
    div     ebx
    add     r15, rax
    cmp     r15, r14
    jge     .count_done
    inc     ecx
    jmp     .count
.count_done:
    cmp     r15, r14
    jl      .lower
    mov     r11d, ebx
    lea     r9d, [rbx + 1]
    jmp     .bs
.lower:
    lea     r10d, [rbx - 1]
    jmp     .bs

.done:
    mov     eax, r11d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

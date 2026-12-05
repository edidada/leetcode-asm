; LeetCode 3014. Minimum Number of Pushes to Type Word I
; int minimumPushes(char *word)
; 8 个按键，每个按键上第 1 个字母需 1 次按键，第 2 个需 2 次，依此类推。
; 统计每个字母出现次数并降序排序，把出现最多的字母放在最便宜的位置。
;
; System V AMD64 ABI: rdi = word, 返回值 eax

default rel

section .bss
align 4
pushes_freq:
    resd 26

section .text
global minimumPushes
minimumPushes:
    lea     r8, [rel pushes_freq]

    xor     eax, eax
.zero:
    cmp     eax, 26
    jge     .count
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.count:
    xor     ecx, ecx                ; 字符串下标
.count_loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .sort_init
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count_loop

.sort_init:
    ; 选择排序，按频次降序
    xor     ecx, ecx                ; i
.outer:
    cmp     ecx, 26
    jge     .sum_init
    mov     edx, ecx                ; max index
    lea     eax, [rcx + 1]          ; j
.inner:
    cmp     eax, 26
    jge     .swap
    mov     r9d, dword [r8 + rax*4]
    mov     r10d, dword [r8 + rdx*4]
    cmp     r9d, r10d
    jle     .inner_next
    mov     edx, eax
.inner_next:
    inc     eax
    jmp     .inner
.swap:
    cmp     edx, ecx
    je      .outer_next
    mov     r9d, dword [r8 + rcx*4]
    mov     r10d, dword [r8 + rdx*4]
    mov     dword [r8 + rcx*4], r10d
    mov     dword [r8 + rdx*4], r9d
.outer_next:
    inc     ecx
    jmp     .outer

.sum_init:
    xor     eax, eax                ; total pushes
    xor     ecx, ecx                ; rank
.sum_loop:
    cmp     ecx, 26
    jge     .done
    mov     edx, dword [r8 + rcx*4]
    test    edx, edx
    jz      .done                   ; 剩余频次全为 0
    mov     r9d, ecx
    shr     r9d, 3                  ; rank / 8
    inc     r9d                     ; 按键次数
    imul    edx, r9d
    add     eax, edx
    inc     ecx
    jmp     .sum_loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

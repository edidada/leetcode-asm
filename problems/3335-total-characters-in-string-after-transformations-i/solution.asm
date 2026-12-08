; LeetCode 3335. Total Characters in String After Transformations I
; int lengthAfterTransformations(char *s, int t)
; 统计 26 个字母的出现次数，每次变换时 z 同时产生 a 和 b，
; 其余字母整体后移一位。所有计数对 1e9+7 取模。
;
; System V AMD64 ABI: rdi = s, esi = t, 返回值 eax

default rel

section .bss
align 4
tc_cnt:
    resd 26

section .text
global lengthAfterTransformations
lengthAfterTransformations:
    push    rbx
    push    r12
    push    r13

    mov     r12, rdi                ; s
    mov     r13d, esi               ; t
    lea     rbx, [rel tc_cnt]

    ; 清空计数数组
    xor     ecx, ecx
.zero:
    mov     dword [rbx + rcx*4], 0
    inc     ecx
    cmp     ecx, 26
    jl      .zero

    ; 统计字符
.count:
    movzx   eax, byte [r12]
    test    al, al
    jz      .count_done
    sub     eax, 'a'
    inc     dword [rbx + rax*4]
    inc     r12
    jmp     .count
.count_done:
    mov     r8d, 1000000007

.transform:
    test    r13d, r13d
    jle     .sum
    mov     r9d, dword [rbx + 25*4] ; z 的数量
    mov     ecx, 25
.shift:
    cmp     ecx, 2
    jl      .shift_done
    mov     eax, dword [rbx + rcx*4 - 4]
    mov     dword [rbx + rcx*4], eax
    dec     ecx
    jmp     .shift
.shift_done:
    mov     eax, dword [rbx]        ; 原来的 a
    add     eax, r9d                ; 加上 z 生成的一个 a
    cmp     eax, r8d
    jl      .no_mod
    sub     eax, r8d
.no_mod:
    mov     dword [rbx + 4], eax    ; b = a + z
    mov     dword [rbx], r9d        ; a = z
    dec     r13d
    jmp     .transform

.sum:
    xor     r10d, r10d              ; 64 位累加
    xor     ecx, ecx
.sum_loop:
    cmp     ecx, 26
    jge     .sum_done
    mov     eax, dword [rbx + rcx*4]
    add     r10, rax
    inc     ecx
    jmp     .sum_loop
.sum_done:
    mov     rax, r10
    xor     edx, edx
    mov     rcx, 1000000007
    div     rcx
    mov     eax, edx

    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 2268. Minimum Number of Keypresses
; int minimumKeypresses(char *s)
; 统计每个字母的出现次数，按频率从大到小排序。前 9 个字母放在第一层，只需按一次；
; 接下来的 9 个需要按两次，依此类推。
;
; System V AMD64 ABI: rdi = s

default rel

section .bss
align 4
mk_cnt: resd 26

section .text
global minimumKeypresses
minimumKeypresses:
    push    rbx
    lea     rbx, [rel mk_cnt]

    mov     ecx, 26
.clear:
    dec     ecx
    mov     dword [rbx + rcx*4], 0
    test    ecx, ecx
    jnz     .clear

    xor     ecx, ecx
.count:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .sort
    sub     eax, 'a'
    inc     dword [rbx + rax*4]
    inc     ecx
    jmp     .count

.sort:
    ; 插入排序，按频率降序
    mov     ecx, 1
.outer:
    cmp     ecx, 26
    jge     .sum
    mov     eax, dword [rbx + rcx*4]
    mov     edx, ecx
    dec     edx
.inner:
    cmp     edx, 0
    jl      .place
    mov     r8d, dword [rbx + rdx*4]
    cmp     r8d, eax
    jge     .place
    mov     dword [rbx + rdx*4 + 4], r8d
    dec     edx
    jmp     .inner
.place:
    mov     dword [rbx + rdx*4 + 4], eax
    inc     ecx
    jmp     .outer

.sum:
    xor     r9d, r9d                ; answer
    xor     ecx, ecx
.sum_loop:
    cmp     ecx, 26
    jge     .done
    mov     eax, ecx
    xor     edx, edx
    mov     r8d, 9
    div     r8d                     ; eax = ecx / 9
    inc     eax                     ; 按键次数
    mov     edx, dword [rbx + rcx*4]
    imul    eax, edx
    add     r9d, eax
    inc     ecx
    jmp     .sum_loop

.done:
    mov     eax, r9d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

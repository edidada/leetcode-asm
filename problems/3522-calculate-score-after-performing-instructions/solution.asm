; LeetCode 3522. Calculate Score After Performing Instructions
; long long calculateScore(char **instructions, int n, int *values)
; 按指令模拟：add 累加后前进一格，jump 跳到 i+values[i]，遇到重复访问或越界即停止。
;
; System V AMD64 ABI

default rel

section .bss
align 8
cs_vis:
    resb 100002

section .text
global calculateScore
calculateScore:
    lea     r8, [rel cs_vis]
    xor     eax, eax
    xor     ecx, ecx
.clear:
    cmp     ecx, esi
    jge     .loop_setup
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .clear
.loop_setup:
    xor     ecx, ecx
    xor     eax, eax
.loop:
    cmp     ecx, esi
    jge     .done
    cmp     ecx, 0
    jl      .done
    cmp     byte [r8 + rcx], 0
    jne     .done
    mov     byte [r8 + rcx], 1
    mov     r9, [rdi + rcx * 8]
    cmp     dword [r9], 0x00646461
    jne     .jump
    movsxd  r10, dword [rdx + rcx * 4]
    add     rax, r10
    inc     ecx
    jmp     .loop
.jump:
    movsxd  r10, dword [rdx + rcx * 4]
    add     ecx, r10d
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 2810. Faulty Keyboard
; char *finalString(char *s)
; 顺序输入字符；遇到 'i' 时把当前已输入的字符串反转，其余字符直接追加。
; 结果写入静态缓冲区并返回。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = 缓冲区地址

default rel

section .bss
faulty_buffer:
    resb 1024

section .text
global finalString
finalString:
    lea     r8, [rel faulty_buffer]
    xor     eax, eax                ; 当前长度

.loop:
    mov     cl, byte [rdi]
    test    cl, cl
    jz      .done
    cmp     cl, 'i'
    je      .reverse

    mov     byte [r8 + rax], cl
    inc     eax
    inc     rdi
    jmp     .loop

.reverse:
    xor     ecx, ecx                ; left
    lea     edx, [rax - 1]          ; right
.rev_loop:
    cmp     ecx, edx
    jge     .rev_done
    mov     r9b, byte [r8 + rcx]
    mov     r10b, byte [r8 + rdx]
    mov     byte [r8 + rcx], r10b
    mov     byte [r8 + rdx], r9b
    inc     ecx
    dec     edx
    jmp     .rev_loop
.rev_done:
    inc     rdi
    jmp     .loop

.done:
    mov     byte [r8 + rax], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

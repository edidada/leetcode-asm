; LeetCode 2553. Separate the Digits in an Array
; int *separateDigits(int *nums, int numsSize, int *returnSize)
; 对每个数从低位到高位取数字，暂存到栈上再逆序写入静态结果数组。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
separate_digits_buffer:
    resd 20000

section .text
global separateDigits
separateDigits:
    push    rbx
    push    r12
    sub     rsp, 48                 ; 每个数最多 10 位数字的临时区

    lea     r8, [rel separate_digits_buffer]
    mov     r12, rdx                ; returnSize 指针
    xor     ebx, ebx                ; 结果长度
    xor     r9d, r9d                ; 数组下标

.outer:
    cmp     r9d, esi
    jge     .done
    mov     eax, dword [rdi + r9*4]
    xor     ecx, ecx                ; 位数
    mov     r11d, 10
    test    eax, eax
    jnz     .extract
    mov     dword [rsp], 0          ; 数字 0 单独处理
    mov     ecx, 1
    jmp     .write_start

.extract:
    xor     edx, edx
    div     r11d
    mov     dword [rsp + rcx*4], edx
    inc     ecx
    test    eax, eax
    jnz     .extract

.write_start:
    dec     ecx                     ; 从最高位开始写
.write:
    mov     edx, dword [rsp + rcx*4]
    mov     dword [r8 + rbx*4], edx
    inc     ebx
    dec     ecx
    jns     .write

    inc     r9d
    jmp     .outer

.done:
    mov     dword [r12], ebx
    mov     rax, r8
    add     rsp, 48
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

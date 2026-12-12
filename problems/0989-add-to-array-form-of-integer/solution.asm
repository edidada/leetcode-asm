; LeetCode 989. Add to Array-Form of Integer
; int *addToArrayForm(int *num, int numSize, int k, int *returnSize)
; 从最低位开始做带进位的加法：k 逐位除以 10 取出，剩下来不足的位数继续处理进位。
;
; System V AMD64 ABI: rdi = num, esi = numSize, edx = k, rcx = returnSize

default rel

section .bss
align 8
af_buf:  resd 10005

section .text
global addToArrayForm
addToArrayForm:
    push    rbx
    push    rbp
    push    r12

    mov     ebx, 10                 ; 十进制基数
    mov     rbp, rcx                ; returnSize
    lea     r12, [rel af_buf]
    mov     r8d, 10004              ; 写入位置（自尾向前）
    xor     r9d, r9d                ; 进位
    mov     r10d, edx               ; k
    mov     ecx, esi
    dec     ecx                     ; num 当前下标

.loop:
    test    ecx, ecx
    jns     .body
    test    r10d, r10d
    jnz     .body
    test    r9d, r9d
    jz      .done

.body:
    mov     r11d, r9d               ; sum = 进位
    test    ecx, ecx
    js      .nok
    movsxd  rax, ecx
    add     r11d, [rdi + rax*4]
    dec     ecx
.nok:
    test    r10d, r10d
    jz      .nodiv
    mov     eax, r10d
    xor     edx, edx
    div     ebx
    mov     r10d, eax               ; k /= 10
    add     r11d, edx               ; sum += k % 10
.nodiv:
    mov     eax, r11d
    xor     edx, edx
    div     ebx                     ; edx = sum % 10, eax = sum / 10
    mov     r9d, eax                ; 新进位
    movsxd  rax, r8d
    mov     [r12 + rax*4], edx
    dec     r8d
    jmp     .loop

.done:
    mov     eax, 10004
    sub     eax, r8d
    mov     [rbp], eax
    lea     rdx, [r8 + 1]
    lea     rax, [r12 + rdx*4]
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 129. Sum Root to Leaf Numbers
; int sumNumbers(struct TreeNode *root)

default rel

section .bss
align 8
sn129_sum: resq 1

section .text

; s129(node, val)
s129:
    test    rdi, rdi
    jz      .z
    push    rbx
    push    rbp
    push    r12

    mov     rbx, rdi
    mov     eax, esi
    imul    eax, eax, 10
    add     eax, [rbx]
    mov     ebp, eax

    mov     rcx, [rbx + 8]
    mov     rdx, [rbx + 16]
    mov     r8, rcx
    or      r8, rdx
    jnz     .rec

    movsxd  rax, ebp
    add     [sn129_sum], rax
    jmp     .done
.rec:
    mov     rdi, rcx
    mov     esi, ebp
    call    s129
    mov     rdi, [rbx + 16]
    mov     esi, ebp
    call    s129
.done:
    pop     r12
    pop     rbp
    pop     rbx
    ret
.z:
    ret

global sumNumbers
sumNumbers:
    push    rbx
    sub     rsp, 16
    mov     qword [sn129_sum], 0
    xor     esi, esi
    call    s129
    mov     eax, [sn129_sum]
    add     rsp, 16
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
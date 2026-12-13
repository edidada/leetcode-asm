; LeetCode 670. Maximum Swap
default rel
section .bss
d670: resb 16
section .text
global maximumSwap

; int maximumSwap(int num)
; 拆位后从高位往低位找第一个「右侧存在更大数字」的位置，与右侧最大的（最靠右的）数字交换。
maximumSwap:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov eax, edi
    lea rbx, [rel d670]
    xor ecx, ecx
.split:
    xor edx, edx
    mov esi, 10
    div esi
    mov [rbx + rcx], dl
    inc ecx
    test eax, eax
    jnz .split
    mov r12d, ecx
    mov r13d, ecx
    dec r13d
.outer:
    test r13d, r13d
    js .rebuild
    mov r14d, -1
    mov r15d, -1
    xor r8d, r8d
.inner:
    cmp r8d, r13d
    jge .inner_done
    movzx eax, byte [rbx + r8]
    cmp eax, r15d
    jl .inner_next
    mov r15d, eax
    mov r14d, r8d
.inner_next:
    inc r8d
    jmp .inner
.inner_done:
    movzx eax, byte [rbx + r13]
    cmp r15d, eax
    jle .next_i
    mov [rbx + r13], r15b
    mov [rbx + r14], al
.next_i:
    dec r13d
    jmp .outer
.rebuild:
    xor eax, eax
    mov ecx, r12d
    dec ecx
.rb:
    test ecx, ecx
    js .ret
    imul eax, eax, 10
    movzx edx, byte [rbx + rcx]
    add eax, edx
    dec ecx
    jmp .rb
.ret:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 954. Array of Doubled Pairs
default rel
section .bss
cnt954: resd 100001
section .text
global canReorderDoubled

; bool canReorderDoubled(int *arr, int arrSize)
; 按绝对值计数后从小到大配对：每个 v 需要同样多的 2v，0 必须出现偶数次。
canReorderDoubled:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi
    lea r15, [rel cnt954]
    test r13d, 1
    jnz .false
    xor ecx, ecx
.clr:
    cmp ecx, 100001
    jge .clr_done
    mov dword [r15 + rcx*4], 0
    inc ecx
    jmp .clr
.clr_done:
    xor ebx, ebx
.fill:
    cmp ebx, r13d
    jge .scan_start
    mov eax, [r12 + rbx*4]
    test eax, eax
    jns .pos
    neg eax
.pos:
    inc dword [r15 + rax*4]
    inc ebx
    jmp .fill
.scan_start:
    mov eax, [r15]
    test eax, 1
    jnz .false
    mov ebx, 1
.scan:
    cmp ebx, 100001
    jge .true
    mov eax, [r15 + rbx*4]
    test eax, eax
    jz .scan_next
    mov ecx, ebx
    add ecx, ecx
    cmp ecx, 100000
    jg .false
    mov edx, [r15 + rcx*4]
    cmp edx, eax
    jl .false
    sub edx, eax
    mov [r15 + rcx*4], edx
    mov dword [r15 + rbx*4], 0
.scan_next:
    inc ebx
    jmp .scan
.true:
    mov eax, 1
    jmp .out
.false:
    xor eax, eax
.out:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
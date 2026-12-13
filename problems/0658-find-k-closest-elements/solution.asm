; LeetCode 658. Find K Closest Elements
default rel
section .text
extern malloc
global findClosestElements

; int *findClosestElements(int *arr, int arrSize, int k, int x, int *returnSize)
; 二分找第一个 >= x 的位置，再向两侧扩张挑 k 个，最后按升序拷出。
findClosestElements:
    push rbp
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40
    ; [rsp+0]=l [rsp+8]=r [rsp+16]=cnt [rsp+24]=returnSize
    mov r12, rdi
    mov r13d, esi
    mov r14d, edx
    mov r15d, ecx
    mov [rsp+24], r8
    xor eax, eax
    mov ebx, r13d
.bs:
    cmp eax, ebx
    jge .bs_done
    lea ecx, [rax + rbx]
    shr ecx, 1
    cmp dword [r12 + rcx*4], r15d
    jl .bs_right
    mov ebx, ecx
    jmp .bs
.bs_right:
    lea eax, [rcx + 1]
    jmp .bs
.bs_done:
    movsxd rcx, eax
    dec rcx
    mov [rsp+0], rcx
    movsxd rcx, eax
    mov [rsp+8], rcx
    mov dword [rsp+16], 0
.pick:
    mov eax, [rsp+16]
    cmp eax, r14d
    jge .pick_done
    mov rcx, [rsp+0]
    test rcx, rcx
    js .take_right
    mov rdx, [rsp+8]
    cmp rdx, r13
    jge .take_left
    mov eax, r15d
    sub eax, [r12 + rcx*4]
    mov edx, [r12 + rdx*4]
    sub edx, r15d
    cmp eax, edx
    jg .take_right
.take_left:
    dec qword [rsp+0]
    jmp .pick_next
.take_right:
    inc qword [rsp+8]
.pick_next:
    inc dword [rsp+16]
    jmp .pick
.pick_done:
    mov edi, r14d
    shl edi, 2
    call malloc wrt ..plt
    mov rbx, rax
    mov r8, [rsp+0]
    inc r8
    mov r9, [rsp+8]
    xor ecx, ecx
.w:
    cmp r8, r9
    jge .w_done
    mov edx, [r12 + r8*4]
    mov [rbx + rcx*4], edx
    inc rcx
    inc r8
    jmp .w
.w_done:
    mov rax, [rsp+24]
    mov [rax], r14d
    mov rax, rbx
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; 894. All Possible Full Binary Trees
; struct TreeNode **allPossibleFBT(int n, int *returnSize)
; 按节点数做 DP：size 必须为奇数。tab[s] 存所有 s 个节点的满二叉树根，
; 每棵树由左子树 l（奇数）与右子树 s-1-l 的所有组合构成。
section .text
global allPossibleFBT

extern calloc

allPossibleFBT:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 56
    mov [rsp + 0], rdi           ; n
    mov [rsp + 8], rsi           ; returnSize
    test edi, edi
    jle .zero
    test edi, 1
    jz .zero

    mov edi, 1
    mov esi, 24
    call calloc wrt ..plt
    lea rbx, [rel tab894]
    mov [rbx + 160000], rax      ; tab[1][0]
    lea r12, [rel cnt894]
    mov dword [r12 + 4], 1

    mov dword [rsp + 16], 3       ; s
.loop_s:
    mov eax, [rsp + 16]
    cmp eax, [rsp + 0]
    jg .finish
    mov dword [r12 + rax * 4], 0  ; cnt[s] = 0
    mov dword [rsp + 24], 1       ; l
.loop_l:
    mov eax, [rsp + 16]
    sub eax, 2
    cmp [rsp + 24], eax
    jg .next_s
    mov eax, [rsp + 16]
    dec eax
    sub eax, [rsp + 24]
    mov [rsp + 44], eax           ; r = s - 1 - l
    mov dword [rsp + 32], 0       ; i
.loop_i:
    mov ecx, [rsp + 24]
    mov eax, [r12 + rcx * 4]
    cmp [rsp + 32], eax
    jge .next_l
    movsxd r9, ecx
    imul r9, r9, 160000
    movsxd r10, dword [rsp + 32]
    lea r11, [rbx + r9]
    mov r13, [r11 + r10 * 8]     ; a
    mov dword [rsp + 40], 0       ; j
.loop_j:
    mov ecx, [rsp + 44]
    mov eax, [r12 + rcx * 4]
    cmp [rsp + 40], eax
    jge .next_i
    movsxd r9, ecx
    imul r9, r9, 160000
    movsxd r10, dword [rsp + 40]
    lea r11, [rbx + r9]
    mov r14, [r11 + r10 * 8]     ; b
    mov edi, 1
    mov esi, 24
    call calloc wrt ..plt
    mov [rax + 8], r13            ; left = a
    mov [rax + 16], r14           ; right = b
    mov ecx, [rsp + 16]
    mov edx, [r12 + rcx * 4]
    movsxd r9, edx
    movsxd r8, ecx
    imul r8, r8, 160000
    lea r11, [rbx + r8]
    mov [r11 + r9 * 8], rax
    inc edx
    mov [r12 + rcx * 4], edx
    inc dword [rsp + 40]
    jmp .loop_j
.next_i:
    inc dword [rsp + 32]
    jmp .loop_i
.next_l:
    add dword [rsp + 24], 2
    jmp .loop_l
.next_s:
    add dword [rsp + 16], 2
    jmp .loop_s

.finish:
    mov ecx, [rsp + 0]
    mov edx, [r12 + rcx * 4]
    mov rdi, [rsp + 8]
    mov [rdi], edx
    movsxd r8, ecx
    imul r8, r8, 160000
    lea rax, [rbx + r8]
    jmp .out
.zero:
    mov rdi, [rsp + 8]
    mov dword [rdi], 0
    xor eax, eax
.out:
    add rsp, 56
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

section .bss
tab894: resq 420000
cnt894: resd 21

section .note.GNU-stack noalloc noexec nowrite progbits

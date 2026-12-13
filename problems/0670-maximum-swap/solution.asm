; LeetCode 670. Maximum Swap
default rel
section .bss
dig670:  resd 24
last670: resd 10
section .text
global maximumSwap

; int maximumSwap(int num)
; 拆位为高位在前；记录每个数字最后出现的位置；从左往右找第一个「右侧存在更大数字」
; 的位置，与那个更大数字的最右出现位置交换，只交换一次。
maximumSwap:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov eax, edi
    lea rbx, [rel dig670]
    xor ecx, ecx
.split:
    xor edx, edx
    mov esi, 10
    div esi
    mov [rbx + rcx*4], edx
    inc ecx
    test eax, eax
    jnz .split
    mov r12d, ecx               ; 位数
    xor ecx, ecx
    mov edx, r12d
    dec edx
.rev:
    cmp ecx, edx
    jge .rev_done
    mov eax, [rbx + rcx*4]
    mov esi, [rbx + rdx*4]
    mov [rbx + rcx*4], esi
    mov [rbx + rdx*4], eax
    inc ecx
    dec edx
    jmp .rev
.rev_done:
    lea r14, [rel last670]
    xor eax, eax
.init:
    mov dword [r14 + rax*4], -1
    inc eax
    cmp eax, 10
    jl .init
    xor ecx, ecx
.fill:
    cmp ecx, r12d
    jge .scan
    mov eax, [rbx + rcx*4]
    mov [r14 + rax*4], ecx
    inc ecx
    jmp .fill
.scan:
    xor ecx, ecx
.scan_i:
    cmp ecx, r12d
    jge .rebuild
    mov r8d, [rbx + rcx*4]
    mov r9d, 9
.scan_d:
    cmp r9d, r8d
    jle .next_i
    mov eax, [r14 + r9*4]
    cmp eax, ecx
    jle .dec_d
    mov [rbx + rax*4], r8d
    mov [rbx + rcx*4], r9d
    jmp .rebuild
.dec_d:
    dec r9d
    jmp .scan_d
.next_i:
    inc ecx
    jmp .scan_i
.rebuild:
    xor eax, eax
    xor ecx, ecx
.rb:
    cmp ecx, r12d
    jge .ret
    imul eax, eax, 10
    add eax, [rbx + rcx*4]
    inc ecx
    jmp .rb
.ret:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

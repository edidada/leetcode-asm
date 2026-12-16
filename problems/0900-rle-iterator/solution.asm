; 900. RLE Iterator
; 结构体：{ int *enc; int len; int idx; int rem; } —— enc 0、len 8、idx 12、rem 16
; idx 指向当前 count 的下标（偶数），rem 为当前段剩余可消耗次数。
section .text
global rleIteratorCreate
global rleIteratorNext

extern malloc

; RLEIterator *rleIteratorCreate(int *encoding, int encodingSize)
rleIteratorCreate:
    push rbx
    push r12
    push r13
    mov r12, rdi
    mov r13d, esi
    mov edi, 24
    call malloc wrt ..plt
    mov rbx, rax
    mov [rbx], r12
    mov [rbx + 8], r13d
    mov dword [rbx + 12], 0
    mov dword [rbx + 16], 0
    test r13d, r13d
    jle .done
    mov eax, [r12]
    mov [rbx + 16], eax
.done:
    mov rax, rbx
    pop r13
    pop r12
    pop rbx
    ret

; int rleIteratorNext(RLEIterator *obj, int n)
rleIteratorNext:
    mov rax, [rdi]               ; enc
    mov ecx, [rdi + 12]          ; idx
    mov edx, [rdi + 8]           ; len
    mov r8d, [rdi + 16]          ; rem
.loop:
    cmp ecx, edx
    jge .none
    cmp r8d, esi
    jl .consume
    sub r8d, esi
    mov r9d, [rax + rcx * 4 + 4]
    mov [rdi + 12], ecx
    mov [rdi + 16], r8d
    mov eax, r9d
    ret
.consume:
    sub esi, r8d
    xor r8d, r8d
    add ecx, 2
    cmp ecx, edx
    jge .loop
    mov r8d, [rax + rcx * 4]
    jmp .loop
.none:
    mov [rdi + 12], ecx
    mov [rdi + 16], r8d
    mov eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
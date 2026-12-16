; 703. Kth Largest Element in a Stream
; 结构体：{ int *heap; int size; int k; } —— heap 0、size 8、k 12
; 维护大小为 k 的小根堆，堆顶即第 k 大。
section .text
global kthLargestCreate
global kthLargestAdd

extern malloc

; KthLargest *kthLargestCreate(int k, int *nums, int numsSize)
kthLargestCreate:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12d, edi                ; k
    mov rbx, rsi                 ; nums
    mov r13d, edx                ; n
    mov edi, 16
    call malloc wrt ..plt
    mov r14, rax                 ; obj
    mov dword [r14 + 8], 0       ; size
    mov [r14 + 12], r12d         ; k
    mov edi, r12d
    shl edi, 2
    call malloc wrt ..plt
    mov [r14], rax
    xor r15d, r15d
.loop:
    cmp r15d, r13d
    jge .done
    mov rdi, r14
    mov esi, [rbx + r15 * 4]
    call kthLargestAdd
    inc r15d
    jmp .loop
.done:
    mov rax, r14
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

; int kthLargestAdd(KthLargest *obj, int val)
kthLargestAdd:
    mov rax, [rdi]               ; heap
    mov ecx, [rdi + 8]           ; size
    mov edx, [rdi + 12]          ; k
    cmp ecx, edx
    jge .full
    ; 未满：追加到末尾并上浮
    mov [rax + rcx * 4], esi
    inc ecx
    mov [rdi + 8], ecx
    dec ecx                      ; i = size - 1
.up:
    test ecx, ecx
    jle .ret
    mov r8d, ecx
    dec r8d
    shr r8d, 1                   ; parent
    mov r9d, [rax + r8 * 4]
    mov r10d, [rax + rcx * 4]
    cmp r10d, r9d
    jge .ret
    mov [rax + r8 * 4], r10d
    mov [rax + rcx * 4], r9d
    mov ecx, r8d
    jmp .up
.full:
    mov r9d, [rax]
    cmp esi, r9d
    jle .ret
    mov [rax], esi
    xor edx, edx                 ; i = 0
.down:
    lea r8d, [rdx * 2 + 1]       ; left
    cmp r8d, ecx
    jge .ret
    lea r11d, [r8d + 1]          ; right
    mov r9d, r8d
    cmp r11d, ecx
    jge .noright
    mov r10d, [rax + r11 * 4]
    cmp r10d, [rax + r9 * 4]
    jge .noright
    mov r9d, r11d
.noright:
    mov r10d, [rax + rdx * 4]
    mov esi, [rax + r9 * 4]
    cmp esi, r10d
    jge .ret
    mov [rax + rdx * 4], esi
    mov [rax + r9 * 4], r10d
    mov edx, r9d
    jmp .down
.ret:
    mov eax, [rax]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
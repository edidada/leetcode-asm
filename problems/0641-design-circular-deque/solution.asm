; 641. Design Circular Deque
; 结构体：{ int *a; int k; int head; int size; } —— a 0、k 8、head 12、size 16
section .text
global myCircularDequeCreate
global myCircularDequeInsertFront
global myCircularDequeInsertLast
global myCircularDequeDeleteFront
global myCircularDequeDeleteLast
global myCircularDequeGetFront
global myCircularDequeGetRear
global myCircularDequeIsEmpty
global myCircularDequeIsFull

extern calloc
extern malloc

; MyCircularDeque *myCircularDequeCreate(int k)
myCircularDequeCreate:
    push rbx
    push r12
    sub rsp, 8
    mov r12d, edi
    mov edi, 1
    mov esi, 24
    call calloc wrt ..plt
    mov rbx, rax
    mov [rbx + 8], r12d
    mov edi, r12d
    shl edi, 2
    call malloc wrt ..plt
    mov [rbx], rax
    mov rax, rbx
    add rsp, 8
    pop r12
    pop rbx
    ret

; bool myCircularDequeInsertFront(MyCircularDeque *obj, int value)
myCircularDequeInsertFront:
    mov eax, [rdi + 16]
    cmp eax, [rdi + 8]
    jge .fail
    mov ecx, [rdi + 12]
    dec ecx
    test ecx, ecx
    jns .ok
    mov ecx, [rdi + 8]
    dec ecx
.ok:
    mov [rdi + 12], ecx
    mov rax, [rdi]
    mov [rax + rcx * 4], esi
    inc dword [rdi + 16]
    mov eax, 1
    ret
.fail:
    xor eax, eax
    ret

; bool myCircularDequeInsertLast(MyCircularDeque *obj, int value)
myCircularDequeInsertLast:
    mov eax, [rdi + 16]
    cmp eax, [rdi + 8]
    jge .fail
    add eax, [rdi + 12]
    xor edx, edx
    mov r8d, [rdi + 8]
    div r8d
    mov rax, [rdi]
    mov [rax + rdx * 4], esi
    inc dword [rdi + 16]
    mov eax, 1
    ret
.fail:
    xor eax, eax
    ret

; bool myCircularDequeDeleteFront(MyCircularDeque *obj)
myCircularDequeDeleteFront:
    mov eax, [rdi + 16]
    test eax, eax
    jle .fail
    mov ecx, [rdi + 12]
    inc ecx
    cmp ecx, [rdi + 8]
    jl .set
    xor ecx, ecx
.set:
    mov [rdi + 12], ecx
    dec dword [rdi + 16]
    mov eax, 1
    ret
.fail:
    xor eax, eax
    ret

; bool myCircularDequeDeleteLast(MyCircularDeque *obj)
myCircularDequeDeleteLast:
    mov eax, [rdi + 16]
    test eax, eax
    jle .fail
    dec dword [rdi + 16]
    mov eax, 1
    ret
.fail:
    xor eax, eax
    ret

; int myCircularDequeGetFront(MyCircularDeque *obj)
myCircularDequeGetFront:
    mov eax, [rdi + 16]
    test eax, eax
    jle .none
    mov rax, [rdi]
    mov ecx, [rdi + 12]
    mov eax, [rax + rcx * 4]
    ret
.none:
    mov eax, -1
    ret

; int myCircularDequeGetRear(MyCircularDeque *obj)
myCircularDequeGetRear:
    mov eax, [rdi + 16]
    test eax, eax
    jle .none
    add eax, [rdi + 12]
    dec eax
    xor edx, edx
    mov ecx, [rdi + 8]
    div ecx
    mov rax, [rdi]
    mov eax, [rax + rdx * 4]
    ret
.none:
    mov eax, -1
    ret

; bool myCircularDequeIsEmpty(MyCircularDeque *obj)
myCircularDequeIsEmpty:
    xor eax, eax
    cmp dword [rdi + 16], 0
    sete al
    ret

; bool myCircularDequeIsFull(MyCircularDeque *obj)
myCircularDequeIsFull:
    xor eax, eax
    mov ecx, [rdi + 16]
    cmp ecx, [rdi + 8]
    sete al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
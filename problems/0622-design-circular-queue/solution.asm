; 622. Design Circular Queue
; 结构体：{ int *a; int k; int head; int size; } —— a 0、k 8、head 12、size 16
section .text
global myCircularQueueCreate
global myCircularQueueEnQueue
global myCircularQueueDeQueue
global myCircularQueueFront
global myCircularQueueRear
global myCircularQueueIsEmpty
global myCircularQueueIsFull

extern calloc
extern malloc

; MyCircularQueue *myCircularQueueCreate(int k)
myCircularQueueCreate:
    push rbx
    push r12
    sub rsp, 8
    mov r12d, edi
    mov edi, 1
    mov esi, 24
    call calloc wrt ..plt
    mov rbx, rax
    mov [rbx + 8], r12d          ; k
    mov edi, r12d
    shl edi, 2
    call malloc wrt ..plt
    mov [rbx], rax
    mov rax, rbx
    add rsp, 8
    pop r12
    pop rbx
    ret

; bool myCircularQueueEnQueue(MyCircularQueue *obj, int value)
myCircularQueueEnQueue:
    mov eax, [rdi + 16]          ; size
    cmp eax, [rdi + 8]
    jge .fail
    mov eax, [rdi + 16]
    add eax, [rdi + 12]          ; head + size
    xor edx, edx
    mov r8d, [rdi + 8]           ; k
    div r8d                      ; 余数在 edx
    mov r9, [rdi]
    mov [r9 + rdx * 4], esi
    inc dword [rdi + 16]
    mov eax, 1
    ret
.fail:
    xor eax, eax
    ret

; bool myCircularQueueDeQueue(MyCircularQueue *obj)
myCircularQueueDeQueue:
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

; int myCircularQueueFront(MyCircularQueue *obj)
myCircularQueueFront:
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

; int myCircularQueueRear(MyCircularQueue *obj)
myCircularQueueRear:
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

; bool myCircularQueueIsEmpty(MyCircularQueue *obj)
myCircularQueueIsEmpty:
    xor eax, eax
    cmp dword [rdi + 16], 0
    sete al
    ret

; bool myCircularQueueIsFull(MyCircularQueue *obj)
myCircularQueueIsFull:
    xor eax, eax
    mov ecx, [rdi + 16]
    cmp ecx, [rdi + 8]
    sete al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
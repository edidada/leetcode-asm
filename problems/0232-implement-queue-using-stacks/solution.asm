; 232. Implement Queue using Stacks
; 结构体：{ int *in; int *out; int ni; int no; } —— in 0、out 8、ni 16、no 20
; push 只进 in；pop / peek 时若 out 为空，就把 in 全部倒进 out，此时 out 栈顶即队首。
section .text
global myQueueCreate
global myQueuePush
global myQueuePop
global myQueuePeek
global myQueueEmpty

extern malloc

; MyQueue *myQueueCreate(void)
myQueueCreate:
    push rbx
    mov edi, 24
    call malloc wrt ..plt
    mov rbx, rax
    mov qword [rbx + 16], 0       ; ni = 0, no = 0
    mov edi, 10005 * 4
    call malloc wrt ..plt
    mov [rbx + 0], rax
    mov edi, 10005 * 4
    call malloc wrt ..plt
    mov [rbx + 8], rax
    mov rax, rbx
    pop rbx
    ret

; void myQueuePush(MyQueue *obj, int x)
myQueuePush:
    mov ecx, [rdi + 16]
    mov rax, [rdi + 0]
    mov [rax + rcx * 4], esi
    inc ecx
    mov [rdi + 16], ecx
    ret

; 把 in 倒进 out（内部使用）
fill232:
    mov eax, [rdi + 20]
    test eax, eax
    jnz .ret
    mov ecx, [rdi + 16]           ; ni
    mov rsi, [rdi + 0]            ; in
    mov rdx, [rdi + 8]            ; out
    xor r8d, r8d                  ; no
.transfer:
    test ecx, ecx
    jz .done
    dec ecx
    mov r9d, [rsi + rcx * 4]
    mov [rdx + r8 * 4], r9d
    inc r8d
    jmp .transfer
.done:
    mov [rdi + 16], ecx           ; ni = 0
    mov [rdi + 20], r8d
.ret:
    ret

; int myQueuePop(MyQueue *obj)
myQueuePop:
    push rbx
    mov rbx, rdi
    call fill232
    mov eax, [rbx + 20]
    dec eax
    mov [rbx + 20], eax
    mov rdx, [rbx + 8]
    mov eax, [rdx + rax * 4]
    pop rbx
    ret

; int myQueuePeek(MyQueue *obj)
myQueuePeek:
    push rbx
    mov rbx, rdi
    call fill232
    mov eax, [rbx + 20]
    dec eax
    mov rdx, [rbx + 8]
    mov eax, [rdx + rax * 4]
    pop rbx
    ret

; bool myQueueEmpty(MyQueue *obj)
myQueueEmpty:
    mov eax, [rdi + 16]
    or eax, [rdi + 20]
    sete al
    movzx eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

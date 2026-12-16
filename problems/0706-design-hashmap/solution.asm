; 706. Design HashMap
; 结构体：{ int *vals; } —— vals 0；直接寻址表 1000001 个 int，初值 -1
section .text
global myHashMapCreate
global myHashMapPut
global myHashMapGet
global myHashMapRemove

extern calloc
extern malloc
extern memset

; MyHashMap *myHashMapCreate(void)
myHashMapCreate:
    push rbx
    push r12
    sub rsp, 8
    mov edi, 1
    mov esi, 8
    call calloc wrt ..plt
    mov rbx, rax
    mov edi, 4000004
    call malloc wrt ..plt
    mov [rbx], rax
    mov rdi, rax
    mov esi, 255
    mov edx, 4000004
    call memset wrt ..plt
    mov rax, rbx
    add rsp, 8
    pop r12
    pop rbx
    ret

; void myHashMapPut(MyHashMap *obj, int key, int value)
myHashMapPut:
    mov rax, [rdi]
    mov [rax + rsi * 4], edx
    ret

; int myHashMapGet(MyHashMap *obj, int key)
myHashMapGet:
    mov rax, [rdi]
    mov eax, [rax + rsi * 4]
    ret

; void myHashMapRemove(MyHashMap *obj, int key)
myHashMapRemove:
    mov rax, [rdi]
    mov dword [rax + rsi * 4], -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
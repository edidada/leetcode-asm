; 705. Design HashSet
; 结构体：{ unsigned char *bits; } —— bits 0
; 值域 0..1000000，用位图 1000001 位（125001 字节）。
section .text
global myHashSetCreate
global myHashSetAdd
global myHashSetRemove
global myHashSetContains

extern calloc

; MyHashSet *myHashSetCreate(void)
myHashSetCreate:
    push rbx
    mov edi, 1
    mov esi, 8
    call calloc wrt ..plt
    mov rbx, rax
    mov edi, 125001
    mov esi, 1
    call calloc wrt ..plt
    mov [rbx], rax
    mov rax, rbx
    pop rbx
    ret

; void myHashSetAdd(MyHashSet *obj, int key)
myHashSetAdd:
    mov rax, [rdi]
    mov ecx, esi
    and ecx, 7
    shr esi, 3
    mov edx, 1
    shl edx, cl
    or byte [rax + rsi], dl
    ret

; void myHashSetRemove(MyHashSet *obj, int key)
myHashSetRemove:
    mov rax, [rdi]
    mov ecx, esi
    and ecx, 7
    shr esi, 3
    mov edx, 1
    shl edx, cl
    not edx
    and byte [rax + rsi], dl
    ret

; bool myHashSetContains(MyHashSet *obj, int key)
myHashSetContains:
    mov rax, [rdi]
    mov ecx, esi
    and ecx, 7
    shr esi, 3
    movzx eax, byte [rax + rsi]
    shr eax, cl
    and eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
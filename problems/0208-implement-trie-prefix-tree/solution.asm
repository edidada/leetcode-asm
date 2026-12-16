; 208. Implement Trie (Prefix Tree)
; 节点布局：next[26] 指针占偏移 0..200，isEnd 在偏移 208，总大小 216。
; 全部节点 calloc 清零，子节点指针为空即不存在。
section .text
global trieCreate
global trieInsert
global trieSearch
global trieStartsWith

extern calloc

; Trie *trieCreate(void)
trieCreate:
    mov edi, 1
    mov esi, 216
    call calloc wrt ..plt
    ret

; void trieInsert(Trie *obj, char *word)
trieInsert:
    push rbx
    push r12
    push r13
    mov rbx, rdi                 ; 当前节点
    mov r12, rsi                 ; word 指针
.loop:
    movzx eax, byte [r12]
    test eax, eax
    jz .end
    sub eax, 97
    movsxd r13, eax
    mov rcx, [rbx + r13 * 8]
    test rcx, rcx
    jnz .have
    mov edi, 1
    mov esi, 216
    call calloc wrt ..plt
    mov [rbx + r13 * 8], rax
    mov rcx, rax
.have:
    mov rbx, rcx
    inc r12
    jmp .loop
.end:
    mov dword [rbx + 208], 1
    pop r13
    pop r12
    pop rbx
    ret

; bool trieSearch(Trie *obj, char *word)
trieSearch:
    push rbx
    mov rbx, rdi
.loop:
    movzx eax, byte [rsi]
    test eax, eax
    jz .end
    sub eax, 97
    mov rbx, [rbx + rax * 8]
    test rbx, rbx
    jz .false
    inc rsi
    jmp .loop
.end:
    mov eax, [rbx + 208]
    test eax, eax
    setne al
    movzx eax, al
    pop rbx
    ret
.false:
    xor eax, eax
    pop rbx
    ret

; bool trieStartsWith(Trie *obj, char *prefix)
trieStartsWith:
    push rbx
    mov rbx, rdi
.loop:
    movzx eax, byte [rsi]
    test eax, eax
    jz .true
    sub eax, 97
    mov rbx, [rbx + rax * 8]
    test rbx, rbx
    jz .false
    inc rsi
    jmp .loop
.true:
    mov eax, 1
    pop rbx
    ret
.false:
    xor eax, eax
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
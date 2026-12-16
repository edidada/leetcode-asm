.intel_syntax noprefix
# 208. Implement Trie (Prefix Tree)
# 节点布局：next[26] 指针占偏移 0..200，isEnd 在偏移 208，总大小 216。
# 全部节点 calloc 清零，子节点指针为空即不存在。
.text
.globl trieCreate
.globl trieInsert
.globl trieSearch
.globl trieStartsWith

.extern calloc

# Trie *trieCreate(void)
trieCreate:
mov edi, 1
mov esi, 216
call calloc@PLT
ret

# void trieInsert(Trie *obj, char *word)
trieInsert:
push rbx
push r12
push r13
mov rbx, rdi  # 当前节点
mov r12, rsi  # word 指针
L_trieInsert__loop:
movzx eax, byte ptr [r12]
test eax, eax
jz L_trieInsert__end
sub eax, 97
movsxd r13, eax
mov rcx, [rbx + r13 * 8]
test rcx, rcx
jnz L_trieInsert__have
mov edi, 1
mov esi, 216
call calloc@PLT
mov [rbx + r13 * 8], rax
mov rcx, rax
L_trieInsert__have:
mov rbx, rcx
inc r12
jmp L_trieInsert__loop
L_trieInsert__end:
mov dword ptr [rbx + 208], 1
pop r13
pop r12
pop rbx
ret

# bool trieSearch(Trie *obj, char *word)
trieSearch:
push rbx
mov rbx, rdi
L_trieSearch__loop:
movzx eax, byte ptr [rsi]
test eax, eax
jz L_trieSearch__end
sub eax, 97
mov rbx, [rbx + rax * 8]
test rbx, rbx
jz L_trieSearch__false
inc rsi
jmp L_trieSearch__loop
L_trieSearch__end:
mov eax, [rbx + 208]
test eax, eax
setne al
movzx eax, al
pop rbx
ret
L_trieSearch__false:
xor eax, eax
pop rbx
ret

# bool trieStartsWith(Trie *obj, char *prefix)
trieStartsWith:
push rbx
mov rbx, rdi
L_trieStartsWith__loop:
movzx eax, byte ptr [rsi]
test eax, eax
jz L_trieStartsWith__true
sub eax, 97
mov rbx, [rbx + rax * 8]
test rbx, rbx
jz L_trieStartsWith__false
inc rsi
jmp L_trieStartsWith__loop
L_trieStartsWith__true:
mov eax, 1
pop rbx
ret
L_trieStartsWith__false:
xor eax, eax
pop rbx
ret

.section .note.GNU-stack,"",@progbits

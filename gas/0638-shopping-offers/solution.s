.intel_syntax noprefix
# LeetCode 638. Shopping Offers

.bss
.balign 8
memo638: .zero 7086244
.balign 8
price638: .zero 8
.balign 8
sp638: .zero 8
.balign 8
n638: .zero 4
.balign 8
ssz638: .zero 4
.balign 8
needs638: .zero 8
.text
.globl shoppingOffers

# dfs638(rdi = needs 数组) -> eax 最小花费
dfs638:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 72
mov r12, rdi
mov r13d, [rip+n638]
# key = Σ needs[i] * 11^i
xor eax, eax
xor ecx, ecx
mov r8d, 1
L_dfs638__kl:
cmp ecx, r13d
jge L_dfs638__kld
mov edx, [r12+rcx*4]
imul edx, r8d
add eax, edx
imul r8d, r8d, 11
inc ecx
jmp L_dfs638__kl
L_dfs638__kld:
mov [rsp+24], eax
cdqe
lea rdx, [rip+memo638]
cmp dword ptr [rdx+rax*4], -1
je L_dfs638__miss
mov eax, [rdx+rax*4]
jmp L_dfs638__ret
L_dfs638__miss:
# best = Σ price[i]*needs[i]
xor eax, eax
xor ecx, ecx
L_dfs638__bl:
cmp ecx, r13d
jge L_dfs638__bld
mov r8, [rip+price638]
mov edx, [r8+rcx*4]
mov ebp, [r12+rcx*4]
imul edx, ebp
add eax, edx
inc ecx
jmp L_dfs638__bl
L_dfs638__bld:
mov [rsp+32], eax
xor r14d, r14d
L_dfs638__spl:
cmp r14d, [rip+ssz638]
jge L_dfs638__spd
mov r15, [rip+sp638]
movsxd rax, r14d
mov r15, [r15+rax*8]
xor r8d, r8d
xor ecx, ecx
L_dfs638__chk:
cmp ecx, r13d
jge L_dfs638__chkd
mov edx, [r15+rcx*4]
test edx, edx
jz L_dfs638__sk
inc r8d
L_dfs638__sk:
cmp edx, [r12+rcx*4]
jg L_dfs638__nextsp
inc ecx
jmp L_dfs638__chk
L_dfs638__chkd:
test r8d, r8d
jz L_dfs638__nextsp
xor ecx, ecx
L_dfs638__mk:
cmp ecx, r13d
jge L_dfs638__mkd
mov edx, [r12+rcx*4]
mov eax, [r15+rcx*4]
sub edx, eax
mov [rsp+rcx*4], edx
inc ecx
jmp L_dfs638__mk
L_dfs638__mkd:
movsxd rdx, r13d
mov eax, [r15+rdx*4]
mov [rsp+56], eax
lea rdi, [rsp]
call dfs638
add eax, [rsp+56]
cmp eax, [rsp+32]
jge L_dfs638__nextsp
mov [rsp+32], eax
L_dfs638__nextsp:
inc r14d
jmp L_dfs638__spl
L_dfs638__spd:
mov eax, [rsp+32]
mov ecx, [rsp+24]
movsxd rdx, ecx
lea rcx, [rip+memo638]
mov [rcx+rdx*4], eax
L_dfs638__ret:
add rsp, 72
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# shoppingOffers(int *price, int priceSize, int **special, int specialSize,
# int *specialColSize, int *needs, int needsSize)
shoppingOffers:
push rbx
push r12
sub rsp, 8
mov [rip+price638], rdi
mov [rip+n638], esi
mov [rip+sp638], rdx
mov [rip+ssz638], ecx
mov [rip+needs638], r9
lea rdi, [rip+memo638]
mov eax, -1
mov ecx, 1771561
rep stosd
mov rdi, [rip+needs638]
call dfs638
add rsp, 8
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits

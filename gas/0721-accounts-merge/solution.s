.intel_syntax noprefix
# 721. Accounts Merge
# char ***accountsMerge(char ***accounts, int accountsSize, int *accountsColSize,
# int *returnSize, int **returnColumnSizes)
# 1) 把所有邮箱连同所属账户拍平成 16 字节记录，按邮箱字符串排序；
# 2) 排序后相邻相同邮箱就 union 两个账户（并查集 + 路径减半）；
# 3) 按账户首次出现顺序输出每个集合：姓名 + 去重后的邮箱（全局有序，相邻去重即可）。
# 
# 槽位：0 accounts / 8 n / 16 colSize / 24 returnSize / 32 returnColumnSizes
# 40 recCount / 48 循环下标 / 52 k / 56 组数 / 64 结果数组
# 64 结果数组 / 112 当前组 / 116 已填数 / 80..104 临时
.text
.globl accountsMerge

.extern qsort
.extern malloc
.extern strcmp

# int cmp721(const void *a, const void *b)
cmp721:
push rbx
mov rbx, rsi
mov rax, [rdi]
mov rsi, [rbx]
mov rdi, rax
call strcmp@PLT
pop rbx
ret

# int find721(int x) —— 路径减半
find721:
lea rcx, [rip+par721]
mov eax, edi
L_find721__f:
mov edx, [rcx + rax * 4]
cmp edx, eax
je L_find721__done
mov r8d, [rcx + rdx * 4]
mov [rcx + rax * 4], r8d
mov eax, edx
jmp L_find721__f
L_find721__done:
ret

accountsMerge:
push rbp
mov rbp, rsp
push rbx
push r12
push r13
push r14
push r15
sub rsp, 120
mov [rsp + 0], rdi
mov [rsp + 8], esi
mov [rsp + 16], rdx
mov [rsp + 24], rcx
mov [rsp + 32], r8

mov r15, rdi  # accounts
mov r14d, esi  # n
mov r13, rdx  # colSize
lea r12, [rip+rec721]

lea rax, [rip+par721]
xor ecx, ecx
L_accountsMerge__init:
cmp ecx, r14d
jge L_accountsMerge__init_done
mov [rax + rcx * 4], ecx
inc ecx
jmp L_accountsMerge__init
L_accountsMerge__init_done:

xor ebx, ebx
mov dword ptr [rsp + 48], 0
L_accountsMerge__flat:
mov ecx, [rsp + 48]
cmp ecx, r14d
jge L_accountsMerge__flat_done
mov rax, [r15 + rcx * 8]
mov r8d, [r13 + rcx * 4]
mov dword ptr [rsp + 80], 1
L_accountsMerge__flat_in:
mov edx, [rsp + 80]
cmp edx, r8d
jge L_accountsMerge__flat_next
movsxd r9, ebx
mov r10, [rax + rdx * 8]
shl r9, 4
mov [r12 + r9], r10
mov [r12 + r9 + 8], ecx
inc ebx
inc dword ptr [rsp + 80]
jmp L_accountsMerge__flat_in
L_accountsMerge__flat_next:
inc dword ptr [rsp + 48]
jmp L_accountsMerge__flat

L_accountsMerge__flat_done:
mov [rsp + 40], ebx
lea rdi, [rip+rec721]
mov esi, ebx
mov edx, 16
lea rcx, [rip+cmp721]
call qsort@PLT

mov dword ptr [rsp + 52], 1
L_accountsMerge__uni:
mov eax, [rsp + 52]
cmp eax, [rsp + 40]
jge L_accountsMerge__uni_done
movsxd rcx, eax
shl rcx, 4
mov rdi, [r12 + rcx - 16]
mov rsi, [r12 + rcx]
call strcmp@PLT
test eax, eax
jnz L_accountsMerge__uni_next
mov eax, [rsp + 52]
movsxd rcx, eax
shl rcx, 4
mov edi, [r12 + rcx - 8]
call find721
mov [rsp + 80], eax  # rootA
mov ecx, [rsp + 52]
movsxd rcx, ecx
shl rcx, 4
mov edi, [r12 + rcx + 8]
call find721
mov ecx, [rsp + 80]
lea rdx, [rip+par721]
cmp ecx, eax
jle L_accountsMerge__small
mov [rdx + rcx * 4], eax
jmp L_accountsMerge__uni_next
L_accountsMerge__small:
mov [rdx + rax * 4], ecx
L_accountsMerge__uni_next:
inc dword ptr [rsp + 52]
jmp L_accountsMerge__uni

L_accountsMerge__uni_done:
lea rdi, [rip+rootcnt721]
xor eax, eax
L_accountsMerge__zero:
cmp eax, r14d
jge L_accountsMerge__zero_done
mov dword ptr [rdi + rax * 4], 0
inc eax
jmp L_accountsMerge__zero
L_accountsMerge__zero_done:

mov dword ptr [rsp + 48], 0
L_accountsMerge__cnt:
mov eax, [rsp + 48]
cmp eax, [rsp + 40]
jge L_accountsMerge__cnt_done
movsxd rax, eax
shl rax, 4
mov edi, [r12 + rax + 8]
call find721
lea rdi, [rip+rootcnt721]
inc dword ptr [rdi + rax * 4]
inc dword ptr [rsp + 48]
jmp L_accountsMerge__cnt
L_accountsMerge__cnt_done:

lea rdi, [rip+par721]
lea rsi, [rip+groups721]
xor eax, eax
xor r9d, r9d
L_accountsMerge__grp:
cmp eax, r14d
jge L_accountsMerge__grp_done
mov edx, [rdi + rax * 4]
cmp edx, eax
jne L_accountsMerge__grp_next
mov [rsi + r9 * 4], eax
inc r9d
L_accountsMerge__grp_next:
inc eax
jmp L_accountsMerge__grp
L_accountsMerge__grp_done:
mov [rsp + 56], r9d

mov edi, r9d
shl edi, 3
call malloc@PLT
mov [rsp + 64], rax
mov edi, [rsp + 56]
shl edi, 2
call malloc@PLT
mov rbx, rax
mov rdi, [rsp + 32]
mov [rdi], rbx
mov rdi, [rsp + 24]
mov ecx, [rsp + 56]
mov [rdi], ecx

mov dword ptr [rsp + 112], 0
L_accountsMerge__group:
mov eax, [rsp + 112]
cmp eax, [rsp + 56]
jge L_accountsMerge__all_done
movsxd rax, eax
lea rsi, [rip+groups721]
mov [rsp + 80], eax  # 这行多余但保留占位
mov r11d, [rsi + rax * 4]  # 根账户
mov [rsp + 88], r11d
lea r10, [rip+rootcnt721]
mov edi, [r10 + r11 * 4]
inc edi
shl edi, 3
call malloc@PLT
mov [rsp + 96], rax  # 组数组
mov rcx, [rsp + 64]
movsxd rdx, dword ptr [rsp + 112]
mov [rcx + rdx * 8], rax
mov r11d, [rsp + 88]
mov rax, [r15 + r11 * 8]
mov rdx, [rax]
mov rcx, [rsp + 96]
mov [rcx], rdx
mov dword ptr [rsp + 116], 1

mov dword ptr [rsp + 48], 0
L_accountsMerge__rec:
mov eax, [rsp + 48]
cmp eax, [rsp + 40]
jge L_accountsMerge__rec_done
movsxd rax, eax
shl rax, 4
mov edi, [r12 + rax + 8]
call find721
cmp eax, [rsp + 88]
jne L_accountsMerge__rec_next
mov eax, [rsp + 48]
movsxd rax, eax
shl rax, 4
mov rsi, [r12 + rax]  # 邮箱
mov ecx, [rsp + 116]
cmp ecx, 1
jle L_accountsMerge__rec_add
movsxd rdx, ecx
mov rcx, [rsp + 96]
mov rdi, [rcx + rdx * 8 - 8]
mov [rsp + 104], rsi
call strcmp@PLT
mov rsi, [rsp + 104]
test eax, eax
jz L_accountsMerge__rec_next
L_accountsMerge__rec_add:
mov rcx, [rsp + 96]
movsxd rdx, dword ptr [rsp + 116]
mov [rcx + rdx * 8], rsi
inc dword ptr [rsp + 116]
L_accountsMerge__rec_next:
inc dword ptr [rsp + 48]
jmp L_accountsMerge__rec
L_accountsMerge__rec_done:
mov eax, [rsp + 112]
movsxd rax, eax
mov ecx, [rsp + 116]
mov [rbx + rax * 4], ecx
inc dword ptr [rsp + 112]
jmp L_accountsMerge__group

L_accountsMerge__all_done:
mov rax, [rsp + 64]
add rsp, 120
pop r15
pop r14
pop r13
pop r12
pop rbx
pop rbp
ret

.bss
.balign 8
par721: .zero 4020
.balign 8
rootcnt721: .zero 4020
.balign 8
groups721: .zero 4020
.balign 8
rec721: .zero 160080

.section .note.GNU-stack,"",@progbits


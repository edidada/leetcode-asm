.intel_syntax noprefix
# 815. Bus Routes
# int numBusesToDestination(int **routes, int routesSize, int *routesColSize, int source, int target)
# 以「线路」为节点做 BFS：某条线路包含当前站点即可换乘，换乘次数即到该线路的层数。
.text
.globl numBusesToDestination

numBusesToDestination:
push rbp
mov rbp, rsp
push rbx
push r12
push r13
push r14
push r15
sub rsp, 24
mov r15, rdi  # routes
mov r14d, esi  # 线路数
mov rbx, rdx  # routesColSize
mov r13d, ecx  # source
mov r12d, r8d  # target
mov dword ptr [rsp + 0], 0  # head
mov dword ptr [rsp + 4], 0  # tail

cmp r13d, r12d
je L_numBusesToDestination__zero

lea rdi, [rip+dist815]
xor ecx, ecx
L_numBusesToDestination__init:
cmp ecx, r14d
jge L_numBusesToDestination__init_done
mov dword ptr [rdi + rcx * 4], -1
inc ecx
jmp L_numBusesToDestination__init
L_numBusesToDestination__init_done:

xor r11d, r11d  # 线路下标
L_numBusesToDestination__seed:
cmp r11d, r14d
jge L_numBusesToDestination__bfs_start
mov rax, [r15 + r11 * 8]
mov r8d, [rbx + r11 * 4]
xor ecx, ecx
L_numBusesToDestination__seed_scan:
cmp ecx, r8d
jge L_numBusesToDestination__seed_next
cmp [rax + rcx * 4], r13d
je L_numBusesToDestination__seed_hit
inc ecx
jmp L_numBusesToDestination__seed_scan
L_numBusesToDestination__seed_hit:
mov dword ptr [rdi + r11 * 4], 1
mov eax, [rsp + 4]
lea rdx, [rip+queue815]
mov [rdx + rax * 4], r11d
inc eax
mov [rsp + 4], eax
L_numBusesToDestination__seed_next:
inc r11d
jmp L_numBusesToDestination__seed

L_numBusesToDestination__bfs_start:
lea rdx, [rip+queue815]
L_numBusesToDestination__pop:
mov eax, [rsp + 0]
cmp eax, [rsp + 4]
jge L_numBusesToDestination__not_found
mov r10d, [rdx + rax * 4]  # 当前线路
inc eax
mov [rsp + 0], eax
mov eax, [rdi + r10 * 4]  # 当前层数
mov [rsp + 8], eax

mov esi, [rbx + r10 * 4]  # 该线路站数
mov rax, [r15 + r10 * 8]  # 该线路站点数组
mov [rsp + 16], rax  # 站点数组
xor r9d, r9d  # 站内下标
L_numBusesToDestination__stop_loop:
cmp r9d, esi
jge L_numBusesToDestination__pop
mov rax, [rsp + 16]
mov ecx, [rax + r9 * 4]  # 站点编号
cmp ecx, r12d
je L_numBusesToDestination__found
xor r11d, r11d  # 其他线路
L_numBusesToDestination__other:
cmp r11d, r14d
jge L_numBusesToDestination__next_stop
cmp dword ptr [rdi + r11 * 4], -1
jne L_numBusesToDestination__other_next
mov rax, [r15 + r11 * 8]
mov r8d, [rbx + r11 * 4]
xor esi, esi
L_numBusesToDestination__other_scan:
cmp esi, r8d
jge L_numBusesToDestination__other_next
cmp [rax + rsi * 4], ecx
je L_numBusesToDestination__link
inc esi
jmp L_numBusesToDestination__other_scan
L_numBusesToDestination__link:
mov eax, [rsp + 8]
inc eax
mov [rdi + r11 * 4], eax  # dist[r2] = dist[r] + 1
mov r8d, [rsp + 4]
mov [rdx + r8 * 4], r11d
inc r8d
mov [rsp + 4], r8d
mov esi, [rbx + r10 * 4]  # 恢复外层站数（esi 被内层用掉）
L_numBusesToDestination__other_next:
inc r11d
jmp L_numBusesToDestination__other
L_numBusesToDestination__next_stop:
mov esi, [rbx + r10 * 4]
inc r9d
jmp L_numBusesToDestination__stop_loop

L_numBusesToDestination__found:
mov eax, [rsp + 8]
jmp L_numBusesToDestination__out
L_numBusesToDestination__not_found:
mov eax, -1
jmp L_numBusesToDestination__out
L_numBusesToDestination__zero:
xor eax, eax
L_numBusesToDestination__out:
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbx
pop rbp
ret

.bss
.balign 8
dist815: .zero 2020
.balign 8
queue815: .zero 2020

.section .note.GNU-stack,"",@progbits


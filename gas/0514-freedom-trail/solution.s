.intel_syntax noprefix
# LeetCode 514. Freedom Trail

.bss
.balign 8
dp514: .zero 420
.balign 8
dp2514: .zero 420
.text
.globl findRotateSteps
.extern strlen

# int findRotateSteps(char *ring, char *key)
# dp[j] = 已经拼出 key 的前缀、且圆环当前停在 ring[j] 的最小步数。
# 每拼一个字符：对所有 ring[j] == 该字符的位置，取 min_i dp[i] + 距离(i,j) + 1（按下按钮）。
findRotateSteps:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi  # ring
mov r13, rsi  # key
mov rdi, r12
call strlen@PLT
mov r14d, eax  # m
mov rdi, r13
call strlen@PLT
mov r15d, eax  # n
lea rbx, [rip+dp514]
lea rbp, [rip+dp2514]
mov eax, 0x3f3f3f3f
xor ecx, ecx
L_findRotateSteps__ini:
cmp ecx, r14d
jge L_findRotateSteps__inid
mov [rbx + rcx*4], eax
inc ecx
jmp L_findRotateSteps__ini
L_findRotateSteps__inid:
mov dword ptr [rbx], 0
xor r8d, r8d  # 已处理的 key 下标
L_findRotateSteps__k:
cmp r8d, r15d
jge L_findRotateSteps__ans
movzx r9d, byte ptr [r13 + r8]
xor r10d, r10d  # 目标位置 j
L_findRotateSteps__j:
cmp r10d, r14d
jge L_findRotateSteps__jd
movzx eax, byte ptr [r12 + r10]
cmp eax, r9d
jne L_findRotateSteps__jn
mov r11d, 0x3f3f3f3f
xor edx, edx  # 出发点 i
L_findRotateSteps__i:
cmp edx, r14d
jge L_findRotateSteps__id
mov eax, [rbx + rdx*4]
cmp eax, 0x3f3f3f3f
je L_findRotateSteps__in
mov esi, edx
sub esi, r10d
jns L_findRotateSteps__abs
neg esi
L_findRotateSteps__abs:
mov edi, r14d
sub edi, esi
cmp edi, esi
jge L_findRotateSteps__dok
mov esi, edi
L_findRotateSteps__dok:
add eax, esi
inc eax
cmp eax, r11d
jge L_findRotateSteps__in
mov r11d, eax
L_findRotateSteps__in:
inc edx
jmp L_findRotateSteps__i
L_findRotateSteps__id:
mov [rbp + r10*4], r11d
jmp L_findRotateSteps__jn2
L_findRotateSteps__jn:
mov dword ptr [rbp + r10*4], 0x3f3f3f3f
L_findRotateSteps__jn2:
inc r10d
jmp L_findRotateSteps__j
L_findRotateSteps__jd:
xor ecx, ecx
L_findRotateSteps__cp:
cmp ecx, r14d
jge L_findRotateSteps__cpd
mov eax, [rbp + rcx*4]
mov [rbx + rcx*4], eax
inc ecx
jmp L_findRotateSteps__cp
L_findRotateSteps__cpd:
inc r8d
jmp L_findRotateSteps__k
L_findRotateSteps__ans:
mov eax, 0x3f3f3f3f
xor ecx, ecx
L_findRotateSteps__mn:
cmp ecx, r14d
jge L_findRotateSteps__mnd
mov edx, [rbx + rcx*4]
cmp edx, eax
jge L_findRotateSteps__mn2
mov eax, edx
L_findRotateSteps__mn2:
inc ecx
jmp L_findRotateSteps__mn
L_findRotateSteps__mnd:
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

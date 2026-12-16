.intel_syntax noprefix
# 1016. Numbers With Repeated Digits
# 答案 = n - [1..n] 中各位数字互不相同的个数。
# 计数按位枚举：先算位数更短的（9 * P(9, L-1)），再对同位数逐位枚举
# 比当前位小的未用数字，剩余位用排列数 P(剩余可选数字, 剩余位数) 累加。
.text
.globl numDupDigitsAtMostN

# 内部：edi = a, esi = b -> eax = P(a, b) = a*(a-1)*...*(a-b+1)
p1016:
mov eax, 1
mov ecx, edi
xor edx, edx
L_p1016__loop:
cmp edx, esi
jge L_p1016__done
imul eax, ecx
dec ecx
inc edx
jmp L_p1016__loop
L_p1016__done:
ret

# int numDupDigitsAtMostN(int n)
numDupDigitsAtMostN:
push rbx
push r12
push r13
push r14
push r15
sub rsp, 80
mov r12d, edi  # n
# 把 n 的各位数字逆序写入 [rsp]，再原地反转成高位在前
mov eax, r12d
mov r8d, 10
xor ecx, ecx
L_numDupDigitsAtMostN__extract:
test eax, eax
jz L_numDupDigitsAtMostN__extracted
xor edx, edx
div r8d
mov [rsp + rcx * 4], edx
inc ecx
jmp L_numDupDigitsAtMostN__extract
L_numDupDigitsAtMostN__extracted:
mov r13d, ecx  # L = 位数
xor eax, eax
lea edx, [ecx - 1]
L_numDupDigitsAtMostN__rev:
cmp eax, edx
jge L_numDupDigitsAtMostN__revdone
mov r8d, [rsp + rax * 4]
mov r9d, [rsp + rdx * 4]
mov [rsp + rax * 4], r9d
mov [rsp + rdx * 4], r8d
inc eax
dec edx
jmp L_numDupDigitsAtMostN__rev
L_numDupDigitsAtMostN__revdone:
xor r14d, r14d  # total
# 1) 位数少于 L 的：9 * P(9, l-1)
mov r15d, 1
L_numDupDigitsAtMostN__less:
cmp r15d, r13d
jge L_numDupDigitsAtMostN__lessdone
mov edi, 9
lea esi, [r15d - 1]
call p1016
imul eax, eax, 9
add r14d, eax
inc r15d
jmp L_numDupDigitsAtMostN__less
L_numDupDigitsAtMostN__lessdone:
# 2) 同位数逐位枚举
xor r15d, r15d  # i
xor ebx, ebx  # used mask
L_numDupDigitsAtMostN__eqloop:
cmp r15d, r13d
jge L_numDupDigitsAtMostN__natural
mov r11d, [rsp + r15 * 4]  # cur = digits[i]
xor r8d, r8d  # x = 0
L_numDupDigitsAtMostN__xloop:
cmp r8d, r11d
jge L_numDupDigitsAtMostN__xdone
test r15d, r15d
jnz L_numDupDigitsAtMostN__nozero
test r8d, r8d
jz L_numDupDigitsAtMostN__skip  # 首位不能为 0
L_numDupDigitsAtMostN__nozero:
bt ebx, r8d
jc L_numDupDigitsAtMostN__skip  # 已用过
mov edi, 9
sub edi, r15d  # 10 - (i + 1)
mov esi, r13d
dec esi
sub esi, r15d  # L - 1 - i
call p1016
add r14d, eax
L_numDupDigitsAtMostN__skip:
inc r8d
jmp L_numDupDigitsAtMostN__xloop
L_numDupDigitsAtMostN__xdone:
bt ebx, r11d
jc L_numDupDigitsAtMostN__dupfound
bts ebx, r11d
inc r15d
jmp L_numDupDigitsAtMostN__eqloop
L_numDupDigitsAtMostN__dupfound:
jmp L_numDupDigitsAtMostN__finish
L_numDupDigitsAtMostN__natural:
inc r14d  # n 自身各位互不相同
L_numDupDigitsAtMostN__finish:
mov eax, r12d
sub eax, r14d
add rsp, 80
pop r15
pop r14
pop r13
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits

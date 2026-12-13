# 316. Remove Duplicate Letters

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：先记录每个字母最后出现位置，再用单调栈扫描：栈顶字母更大且后面还会出现就弹出，最终栈内即字典序最小的去重结果。
- 复杂度：时间 O(n)，空间 O(1)（字母表常数）。

## 测试

- `bcabc` → `abc`，`cbacdcbc` → `acdb`，`abacb` → `abc`，单字符 → 自身。
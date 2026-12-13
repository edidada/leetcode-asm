# 421. Maximum XOR of Two Numbers in an Array

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：把每个数按 30..0 位插入二进制 Trie，同时用当前数沿相反位贪心查询能得到的最优异或值，取全局最大。
- 复杂度：时间 O(31n)，空间 O(31n)。

## 测试

- `[3,10,5,25,2,8]` → 28；官方第二样例 → 127；单元素 → 0。
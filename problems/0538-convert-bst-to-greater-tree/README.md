# 538. Convert BST to Greater Tree

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：反中序遍历（右 → 根 → 左）时序列是降序的，用滚动累加和改写每个结点，即得到所有大于等于它的值之和。
- 复杂度：时间 O(n)，空间 O(h)（递归栈）。

## 测试

- 官方 `[4,1,6,0,2,5,7,null,null,null,3,null,null,null,8]` → `[30,36,21,36,35,26,15,null,null,null,33,null,null,null,8]`；`[0,null,1]` → `[1,null,1]`。
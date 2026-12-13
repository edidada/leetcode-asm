# 530. Minimum Absolute Difference in BST

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：BST 中序遍历天然有序，记录上一个访问值，边遍历边更新相邻差的最小值；进入函数时重置静态状态，可重复调用。
- 复杂度：时间 O(n)，空间 O(h)（递归栈）。

## 测试

- 官方样例 `[4,2,6,1,3]` → 1；`[1,0,48,null,null,12,49]` → 1；`[1,null,3,2]` → 1。
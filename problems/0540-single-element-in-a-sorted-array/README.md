# 540. Single Element in a Sorted Array

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：二分。单个元素左侧所有配对都以「偶下标」开头，右侧以「奇下标」开头，据此决定向哪边收缩，O(log n)。
- 复杂度：时间 O(log n)，空间 O(1)。

## 测试

- 官方样例 → 2；`[3,3,7,7,10,11,11]` → 10；单元素 → 1；`[1,1,2]` → 2。
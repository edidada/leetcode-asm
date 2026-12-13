# 331. Verify Preorder Serialization of a Binary Tree

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：槽位计数法。初始 1 个空槽，读到任意节点消耗 1 个槽，读到数字节点再补 2 个槽；槽数一旦为负即非法，结束时槽数必须归零。
- 复杂度：时间 O(n)，空间 O(1)。

## 测试

- 官方合法串通过，`1,#`、`9,#,#,1`、`1,#,#,#,#` 判非法，`#` 合法。
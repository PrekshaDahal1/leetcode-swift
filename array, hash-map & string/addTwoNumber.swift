// Add Two Numbers (LeetCode 2) - leetcode.com/problems/add-two-numbers
// Approach: walk both lists together, add the digits with a carry, and build the result after a dummy head.
// Time: O(max(m, n)), Space: O(max(m, n)) for the result list.

class Solution {
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        let dummy = ListNode(0)
        var tail = dummy
        var a = l1
        var b = l2
        var carry = 0

        while a != nil || b != nil || carry > 0 {
            let sum = (a?.val ?? 0) + (b?.val ?? 0) + carry
            carry = sum / 10

            let node = ListNode(sum % 10)
            tail.next = node
            tail = node

            a = a?.next
            b = b?.next
        }

        return dummy.next
    }
}

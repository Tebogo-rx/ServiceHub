ServiceHub - Decision Table

1. Purpose

This decision table defines the proposed rules for assigning ticket priorities and managing ticket statuses in ServiceHub.

It helps ensure that supprt requests are handled consistently and that technicians understand what actions should be taken.

2. Ticket Priority Decision Table

The following table shows how ticket priority should be determined based on the seriousness and impact of a problem.

| Condition/Scenarios                             | Critcal | High | Medium | Low |
|---------------------------------------------------------------------------------|
|Essential business operations completely stopped | Yes     | No   | No     | No  |
|Serveral employees affected by a serious problem | No      | Yes  | No     | No  |
|One employee affected ny a serious problem       | No      | No   | Yes    | No  |
|Minor issue with little impact on work           | No      | No   | No     | Yes |

Priority Actions

|Priority | Action
|---------------------------------------------------------------------------------|
|Critial  | Escalate immediately for urgent attention.
|High     | Give the issue priority attention.
|Medium   | Add to the normal support queue.
|Low      | Schedule for attention when resoutces are available.

3. Ticket Status Decision Table

This table explains the proposed ticket statuses and when they should be used.

|Current Situation                  | Ticket Status | Action             
|-----------------------------------------------------------------------------------|
|Employee submits a new ticket      | Open          | Record the support request.
|Technician starts investigating    | In Progress   | Begine working on the problem.
|Technician has fixed the problem   | Resolved      | Record the solution.
|Resolved ticket is formally closed | Closed        | Complete the support request.

4. Status Transition Rules

The following rules describe the proposed movement between statuses:

1. A newly submitted ticket starts as "Open".
2. An authorised technicain can change an "Open" ticket to "In Progress".
3. Once the problem is fixed, the technician can mark it as "Resolved" and record teh solution.
4. An authorised user can change a "Resolved" ticket to "Closed".
5. If a problem is not fixed, the ticket should remain "In Proress" or return to an appropriate active status.

5. Example Scenarios

Scenario 1: Critical Issue
A network failure prevets the entire company from accessing essential systems.
Condition - Essential business operations are completely stopped.
Priority - Critical.
Action - Escalate immediately.

Scenario 2: High Priority Issue
Serveral employees cannot access an important business application.
Condition - Multiple employees are affected.
Priority - High.
Action - Give the issue priority attention.

Scenario 3: Medium Priority Issue
One empoyee experiences a computer problem but can temporarily use another computer.
Condition - One employee is affected and workaround exists.
Priority - Medium
Action - Add the issue to the normal support queue.

Scenario 4: Low Priority Issue
An employee reports a minor software display issue that does not prevent work.
Condition - Minimal impact on work.
Priority - Low.
Action - Schedule the issue when resources are available.

6. Conclusion

This decision table provides a consisten starting point for assigning ticket priorities and managing ticket statuses.
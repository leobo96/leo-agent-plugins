# Outside requests

Only the lead that runs the adapters (the orchestrator) reads or changes outside systems (tracker, support inbox, error monitor). Roles below it get outside data in their brief and hand up the outside changes they want in their report. A skill run directly by the person in the main session still calls its port itself.

## Brief
Before dispatching a role, read what the task needs through the port (read operations only: the parent issue, the conversation, the error) and put it in an `Outside data` section of the brief. Name the changes the role may request (for example "move issue X to In review", "comment on X"); a request for anything else is unusual.

## Report
The role's report has an `Outside requests` section, one line per change: `port | operation | target | content | reason`. Operation names are the port skill's. With no change to ask for, write `none`. A role below a team hub reports to the hub, and the hub passes its roles' `Outside requests` up unchanged in its own report; no role below a hub talks to the orchestrator. A role that needs data it was not given returns a question instead of guessing; re-dispatch it with the answer in `Outside data`.

## Apply
For each request, check it is a write the brief allowed, then call it through the adapter (the port's operation). Do not apply a request twice; do not apply one that failed the check.

## Ask the person
Ask with ask-user, naming the requesting agent and the request, before applying any of these:
- any delete;
- more than 5 changes in one run;
- a target the brief did not name;
- a port the repo has no adapter for.

## Log
End the report to the person with an `Outside writes` list: agent, operation, target, outcome (applied, refused, asked). Never apply a write that is not in the list.

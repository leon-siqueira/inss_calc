# What can I improve?

- Leave the calculations for the database. Make a routine, maybe twice or thrice a day to make materialized view in the DB, that will be just accessed and filtered here via the controllers. Also, better visualization of the code. Rails is great for web developing but the gymnastics to get things from the db and making calculations...ugh
- Talking about filtering: Filters!
- Talking about db and visualization: Create tables for labeling the enums. doc_type 1 does not express anything at all!!!
- Make the ranges editable, and move them to configs
- Improve views structure. (Partially done. Just by having the helper it reduces a lot of bloat from the views)
- Validations and formatting (DoB, CPF, NIS, RG. Uniqueness + only 1 of each per employee). It'd be nice to make stimulus check if the doc type already exists on the form when the selector is changed
- More tests. At least for what will spit data for the reports. If those break in future iterations the app would lose at least 50% of its charm :(
- Make a /notificate endpoint to be able to send notifications via JS with an http call
- Make the notification fade automatically after some time
- Add animation to the notification popping on the screen
- Make the employees table update live
- CHange the design of that pagination footer
- Make the employee#show update live
- Improve delete confirmation window

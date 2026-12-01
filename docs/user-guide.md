# SessionKit user guide

SessionKit helps you prepare topics for an appointment. It is a portfolio project, not a clinical service, and does not provide therapy, diagnosis, or treatment recommendations. Share only what you choose.

## Sign in

Open `/login/new` to sign in, or choose **Create a space** to register. New accounts are private members. To sign out, use **Sign out** in the top navigation; you will return to the login page.

### Local demo account

After running `bin/rails db:seed` in development, use:

- **Member**
  - Email: `synthetic@example.test`
  - Password: `synthetic-demo-password`
- **Admin**
  - Email: `synthetic-admin@example.test`
  - Password: `synthetic-admin-password`

These accounts and their content are synthetic and for local development only. The seed task does nothing outside development. The admin role is an operator label only; it does not provide access to other users' check-ins or notes. Do not use these credentials for a deployed environment.

## Create a check-in

From **My check-ins**, choose **New check-in**. Mood, “What matters most right now?”, and the additional note are all optional. Save the check-in to open its session preparation page.

## Build an agenda

On the preparation page, add a topic or question. Use **Edit**, **Remove**, **Move up**, and **Move down** to shape the agenda. Choose **Mark ready** when it feels prepared; changing the agenda clears the ready status so you can mark it ready again.

## Print or save a summary

Choose **Print or save** to open a clean summary in a new tab. Use the page’s **Print** button or your browser’s print dialog to print or save as PDF. The summary is yours to share or keep private.

## Edit and delete

Use **Edit** on a preparation page to update a check-in. **Delete check-in** permanently removes that check-in and its agenda. **Delete my account** removes the account and all its saved check-ins and agendas. These actions cannot be undone.

## Account roles

Self-registration creates a member account. Admin is reserved for an operator and does not grant access to members’ private check-ins or notes. Users cannot change their own role through the app.

this is a rails application for tracking trip expenses and settling debts among participants.

 prerequisites
 - ruby 3.3+ (use rbenv or rvm to manage ruby versions)
 - bundler (gem install bundler)

 setup
 1. clone the repo and cd into the project root:

	 `git clone <repo-url> && cd buckeye_coders_final_project`

 2. install ruby gems:

	 `bundle install`

 3. create and migrate the database:

	 `bin/rails db:create db:migrate db:seed`

 4. (optional) if you need to load example data, run:

	 `bin/rails db:seed`

 running the app
 - start the rails server:

	 `bin/rails server -p 3000`

 - open your browser to `http://localhost:3000`

 usage notes
 - you must sign up / log in to create trips and add expenses.
 - participants are entered as a comma-separated list when creating a trip (for example: `alice, bob, charlie`).
 - when creating an expense, select who paid and which participants share the expense; the app splits the cost equally among the selected participants and calculates net balances and settlement transactions.

 troubleshooting
 - if you see gem or bundler errors, run `bundle install` and ensure your ruby version matches the project's required version.
 - if the server can't start because of missing secret keys or credentials, see `config/credentials.yml.enc` and `AUTHENTICATION.md` for auth-related setup.

 further notes
 - this project uses jwt for authentication and a few security-related gems for password handling; see `Gemfile` and `AUTHENTICATION.md` for details.


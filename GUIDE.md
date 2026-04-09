1. `rails new treasure_map`
2. `bin/rails server`
3. Verify http://127.0.0.1:3000/ looks good

MVC
Database design
Taking a backend-first approach
4. `bin/rails g migration CreateTrips`
5. `bin/rails g migration CreateTripLegs`
6. `bin/rails g migration CreateTripActivities`
7. `bin/rails db:migrate`
8. `bin/rails g annotate_rb:install`
9. `bundle exec annotaterb models`

10. `bin/rails console`

11. Controllers, routes, and views

Challenges:
Add styling
Add auth
Add images to trips using ActiveStorage
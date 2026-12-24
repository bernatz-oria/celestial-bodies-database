psql --username=freecodecamp --dbname=postgres
pg_dump -cC --inserts -U freecodecamp universe > universe.sql
git add universe.sql universe_seed.sql commands.md
git commit -m "Add Celestial Bodies database dump and commands"
git push -u origin main


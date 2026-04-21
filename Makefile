.PHONY: default deploy
.DEFAULT_GOAL := default

default:
	(cd public/; python3 -m http.server 8000)

deploy:
	rsync --verbose --recursive --perms --times --delete --ignore-errors --force --compress \
	--human-readable --progress --exclude '.DS_Store' \
	./public/ annie:/srv/www/memiux/

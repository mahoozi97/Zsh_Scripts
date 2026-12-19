#!/bin/zsh

#A script to make an HTML page

cat <<-EOF
	<HTML>
	<HEAD>

	<TITLE>
	My First Here Document
	</TITLE>
	</HEAD>

	<Body>
	<H1>My First Doc</H1>
	</Body>

	</HTML>
EOF

# convert it to index.html file:
# ./heredoc.sh > index.html

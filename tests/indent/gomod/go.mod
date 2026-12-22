module example.com/app

go 1.22

require (
	github.com/a/b v1.2.3
	github.com/c/d v0.1.0 // indirect
)

replace (
	github.com/a/b => ../b
)

exclude github.com/x/y v1.0.0

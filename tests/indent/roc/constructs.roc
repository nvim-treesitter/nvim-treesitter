app [main!] {
	pf: platform "platform/main.roc",
}

import Json exposing [
	decode,
	encode,
]

Animal := [
	Dog(Str),
	Cat(Str),
].{
	name : Animal -> Str
	name = |animal|
		match animal {
			Dog(dog) => dog
			Cat(cat) =>
				cat.trim()
		}
}

Secret :: {
	key : Str,
	size : U64,
}

to_str : a -> Str
	where [a.to_str : a -> Str]
to_str = |value| value.to_str()

numbers = [
	1,
	2,
]

choose = |num| {
	first =
		if num == 1
			"One"
		else if num == 2
			"Two"
		else
			"Other"

	second = if num > 2 {
		"More"
	} else {
		"Less"
	}

	third = combine(
		first,
		|x| {
			x.concat(second)
		},
	)

	{
		first: first,
		third,
	}
}

format_names = |names|
	names
		.map(|name| name.trim())
		|> Str.join_with(", ")

sum = |list| {
	var $sum = 0
	for num in list {
		$sum = $sum + num
	}

	while $sum > 10 {
		$sum = $sum - 1
	}

	match $sum {
		0 | 1 => crash "none"
		_ => {
			dbg $sum
			$sum
		}
	}
}

text =
	\\Line 1
	\\Line 2

expect
	sum([1, 2]) == 3

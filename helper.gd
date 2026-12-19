extends Node
var gameStarted = false;
var gameEnded = false
var level = 2
var levConfig = [
	{
		"x":10,"z":10,"bot":0.3,"target":130,"desc":"Collect 100 points to qualify to next level. Even after collecting 100 points, the game will not over until you fall.","level":"Welcome to Level 1","win":"Congratulations, you won this level","lose":"Oops, you lost this level"
	},
	{
		"x":5,"z":5,"target":10,"level":"Welcome to Level 2","desc":"dumba","win":"win","lose":"lose","bot":0.3
	}
]

extends Node
var gameStarted = false;
var gameEnded = false
var level = 1
var levConfig = [
	{
		"x":10,"z":10,"bot":0.3,"target":130,"desc":"Collect 100 points to qualify to next level. Even after collecting 100 points, the game will not over until you fall.","level":"Welcome to Level 1","win":"Congratulations, you won this level","lose":"Oops, you lost this level"
	},
	{
		"x":10,"z":10,"target":50,"level":"Welcome to Level 2","desc":"Collect 50 points to win and this level is harder than the previous one","win":"Congratulations, you won this level","lose":"Oops, you lost this level","bot":0.3
	},
	{
		"x":5,"z":5,"target":20,"level":"Welcome to Level 3","desc":"Collect 20 points to win and this is the boss level","win":"Congratulations, you have have finished all levels","lose":"Oops, you lost this level","bot":0.3
	}
]

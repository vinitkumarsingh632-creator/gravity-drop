# Gravity Drop

<p align="center">
<img src="Screenshot\Screenshot 2026-12-20 093619.png" width="30%"/>
<img src="Screenshot\Screenshot 2026-12-20 093638.png" width="30%"/>
<img src="Screenshot\Screenshot 2026-12-20 093651.png" width="30%"/>
</p>

## About

This is a game called gravity drop, it is built in godot. In this game, the stepped tiles falls after few seconds due to gravity and user have to change its position. This game was very interesting to build. This is my first game in which I have added levels to it. Instead of creating multiple scenes for each levels, I have created a Helper file which is configured as autoload means it does not refresh unless we close the game. The tile generator functions uses the Helper file to create tiles based on the current level and other functions like changing the text, detecting win or lose also uses that Helper file. The Helper file store all states like whether game ended or not, level, level configuration, game started or not.

## Learnings

I have learned lots of things through it, like as I have already mentioned this is my first game in which I have added levels, so I have studies different ways to add levels and used the optimal option that suits this game. Other things that I have learnt it is that creating a standardMaterialObject and overriding it through script and using unit vector to change direction.

## Challenges

The main challenge that I faced was to detect the current tiles and slowly make it transparent. Then another challenge was change texture using StandardMaterial. When I was overriding the texture, it was throwing error so i have debugged and resolved that error. Then the another challenge was to add levels in my game, I have studies multiple ways to add levels and decided to store the levels configuration in one file so that I don't have to build separate scenes and functions for each levels.

## How To Play

This game is very simple to play. Use your mouse to control direction and Use the Up Arrow or W to move forward and Spacebar or Down Arrow key to jump. That's it.

One more thing, once you will close the popup, your cursor will get invisible and you cannot move your cursor outside your screen so to make your cursor visible, press Esc key.

[Gravity Drop](https://gravity-drop-export.vercel.app/)

## AI Use

I have used AI to learn things like different ways to implement levels.


extends Node

var scoreWatson = 0
var scoreGarcia = 0
var timeLeft = 60
var lastTimeStop = 60
var update = ""
var musicPlaying = false
var watsonPositionX = 400
var watsonPositionY = 0
var garciaPositionX = 740
var garciaPositionY = 0
var watsonHoldingBall = false
var garciaHoldingBall = false
var gameOver = false
var ballPositionX = 580
var canMove = false
var watsonStunned = false
var garciaStunned = false

# Declare a global variable for the player
var watson : CharacterBody2D = null
var garcia : CharacterBody2D = null
var netWatson : CharacterBody2D = null
var netGarcia : CharacterBody2D = null
